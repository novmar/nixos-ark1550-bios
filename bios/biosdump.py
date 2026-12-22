#!/usr/bin/env python3
"""List the settings of an AMI Aptio 4 BIOS (ARK-1550 / MIO-5271) from a flash dump.

  biosdump.py <full.bin>           > settings.txt
  biosdump.py <full.bin> --table   > table.tsv

Identifies the firmware version by the fingerprint of the BIOS code
(versions/*/info.json next to the script) and takes the options and factory
values from its options.json (extracted by extract.py from the IFR of the Setup
module and StdDefaults). Refuses unknown firmware.
Values are read from the active NVAR store (FFSv2 FV 8C8CE578-... with NVAR); the
last valid entry in the update chain wins. Diff of two listings = what changed in the BIOS.
"""
import glob, hashlib, json, os, re, struct, sys, uuid

NVRAM_FV = "8C8CE578-8A3D-4F1C-9935-896185C32DD3"
VERSIONS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "versions")


def identify(d):
    """(info, options) of the firmware version whose BIOS code fingerprint matches the dump; else exit."""
    for p in sorted(glob.glob(os.path.join(VERSIONS, "*", "info.json"))):
        info = json.load(open(p, encoding="utf-8"))
        c = info["fw_code"]
        if len(d) == info["flash_size"] and \
                hashlib.sha256(d[int(c["start"], 16):int(c["end"], 16)]).hexdigest() == c["sha256"]:
            options = json.load(open(os.path.join(os.path.dirname(p), "options.json"), encoding="utf-8"))
            for q in options:
                q["opts"] = {int(k): v for k, v in q["opts"].items()}
            return info, options
    sys.exit("unknown firmware: the BIOS code fingerprint matches no version in " + VERSIONS + ".\n"
             "Option offsets would not be valid, doing nothing. Add a new version from a dump:\n"
             "  nix develop -c bios/extract.py <full.bin> <id>   (README, New BIOS version)")


def fvs(d):
    for m in re.finditer(b"_FVH", d):
        b = m.start() - 40
        if b < 0 or str(uuid.UUID(bytes_le=d[b + 16:b + 32])).upper() != NVRAM_FV:
            continue
        ln = struct.unpack_from("<Q", d, b + 32)[0]
        if b + ln > len(d) or not d.count(b"NVAR", b, b + ln):
            continue
        # Two NVRAM FVs (A/B). After garbage collection the old one is marked in the
        # FFS header of the NVAR store as MARKED_FOR_UPDATE (state 0xF0 instead of
        # 0xF8); the active one lacks that flag.
        state = d[b + struct.unpack_from("<H", d, b + 48)[0] + 23]
        if state & 0x08:
            yield b, ln


def nvars(d, base, ln):
    """{(name, guid): bytes} - last valid value of each variable."""
    return {k: d[s:e] for k, (_, s, e) in nvar_locs(d, base, ln).items()}


def nvar_locs(d, base, ln):
    """{(name, guid): (entry, data_start, data_end)} of the last valid entry."""
    end = base + ln
    pos = d.find(b"NVAR", base, end)
    out = {}
    seen = set()
    while 0 <= pos < end and d[pos:pos + 4] == b"NVAR":
        size, = struct.unpack_from("<H", d, pos + 4)
        if size < 10 or size == 0xFFFF:
            break
        attr = d[pos + 9]
        if pos not in seen and attr & 0x80 and not attr & 0x08:   # valid, not DATA_ONLY
            p = pos + 10
            if attr & 0x04:
                guid = str(uuid.UUID(bytes_le=d[p:p + 16])).upper(); p += 16
            else:   # index into the GUID store at the end of the FV, grows downwards
                gi = d[p]; p += 1
                g = end - 16 * (gi + 1)
                guid = str(uuid.UUID(bytes_le=d[g:g + 16])).upper()
            if attr & 0x02:
                z = d.index(b"\0", p); name = d[p:z].decode("latin1"); p = z + 1
            else:
                z = p
                while d[z:z + 2] != b"\0\0": z += 2
                name = d[p:z].decode("utf-16le"); p = z + 2
            loc = (pos, p, entry_end(d, pos))
            # walk the update chain to the last valid link
            cur = pos
            while True:
                nxt = int.from_bytes(d[cur + 6:cur + 9], "little")
                if nxt in (0, 0xFFFFFF):
                    break
                cur += nxt
                if d[cur:cur + 4] != b"NVAR":
                    break
                seen.add(cur)
                if d[cur + 9] & 0x80:
                    loc = (cur, cur + 10, entry_end(d, cur))
            out[(name, guid)] = loc
        pos += size
    return out


def entry_end(d, start):
    size, = struct.unpack_from("<H", d, start + 4)
    end = start + size
    if d[start + 9] & 0x10:   # EXT_HDR: size of the ext. header in the last 2 B
        end -= struct.unpack_from("<H", d, end - 2)[0]
    return end


def fmt(v, opts):
    return "" if v is None else f"{v}" + (f" ({opts[v]})" if v in opts else "")


def active(d):
    """(base, len) of the active NVRAM store - the one holding the Setup variable."""
    st = [s for s in fvs(d) if any(k[0] == "Setup" for k in nvar_locs(d, *s))]
    assert len(st) == 1, f"expected one active NVRAM store, found {len(st)}"
    return st[0]


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    d = open(sys.argv[1], "rb").read()
    _, options = identify(d)
    best = nvars(d, *active(d))
    # --table: TSV with menu, factory value, choices and help (for a spreadsheet).
    table = "--table" in sys.argv
    if table:
        print("menu\toption\tvariable+offset\tbytes\tvalue\tdefault\tdiffers\tchoices\thelp")
    for q in options:
        data = best.get((q["var"], q["guid"]))
        cur = int.from_bytes(data[q["off"]:q["off"] + q["size"]], "little") \
            if data is not None and q["off"] + q["size"] <= len(data) else None
        loc = f'{q["var"]}+0x{q["off"]:03X}'
        if not table:
            print(f'{loc}\t{q["prompt"]}\t{fmt(cur, q["opts"]) or "?"}')
            continue
        default = q["default"]
        differs = "*" if cur is not None and default is not None and cur != default else ""
        opts = "; ".join(f"{k}={v}" for k, v in q["opts"].items())
        print("\t".join([q["menu"], q["prompt"], loc, str(q["size"]), fmt(cur, q["opts"]) or "?",
                         fmt(default, q["opts"]), differs, opts, q["help"].replace("\t", " ")]))


if __name__ == "__main__":
    main()
