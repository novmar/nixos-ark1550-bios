#!/usr/bin/env python3
"""Change BIOS values in a flash dump (AMI Aptio 4, ARK-1550 / MIO-5271).

  biosset.py <dump.bin> <new.bin> Setup+0x469=0 Timeout+0x000=3 ...
  biosset.py <dump.bin> <new.bin> BootOrder=0003,0002,0001,0004
  biosset.py <dump.bin> <new.bin> Password=clear
  biosset.py <dump.bin> <new.bin> Version=mio5271-v110 ...   (refuses other firmware)

Overwrites bytes in the data of the last valid NVAR entry of the variable in the
active NVRAM store. Identifies the firmware version like biosdump.py and takes
sizes and allowed values from its options.json. Refuses entries with EXT_HDR
(may carry a checksum). Finally checks that only the requested bytes changed in
the whole image.

Writing on the machine (BIOS region only, flashrom compares and verifies itself):
  flashrom -p internal --ifd -i bios -w new.bin
"""
import os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import biosdump as bd


def main():
    if len(sys.argv) < 4:
        sys.exit(__doc__)
    src, dst, *sets = sys.argv[1:]
    d = open(src, "rb").read()
    info, options = bd.identify(d)
    locs = bd.nvar_locs(d, *bd.active(d))
    qs = {}
    for q in options:
        qs.setdefault((q["var"], q["off"]), q)
    var_guid = {v["name"]: v["guid"] for v in info["variables"]}

    w = bytearray(d)
    allowed = set()
    for s in sets:
        if s.startswith("Version="):
            # settings are written for specific versions (offsets); other firmware = nothing
            if info["id"] not in s[8:].split(","):
                sys.exit(f"settings are for {s[8:]}, firmware in the dump is {info['id']}")
            continue
        if s == "Password=clear":
            # AMITSESetup: 0-39 user password, 40-79 administrator (encoded), 80 Quiet
            # Boot. Zeros = no password: that is how it looks on an ARK without a
            # password and after clear CMOS, when the BIOS does not ask for one.
            loc = locs.get(("AMITSESetup", var_guid.get("AMITSESetup")))
            if not loc or d[loc[0] + 9] & 0x10 or loc[2] - loc[1] != 81:
                sys.exit("AMITSESetup is missing, has EXT_HDR or an unexpected length")
            _, a, _ = loc
            had = [n for n, r in (("user", range(0, 40)), ("administrator", range(40, 80)))
                   if any(d[a + i] for i in r)]
            w[a:a + 80] = bytes(80)
            allowed.update(range(a, a + 80))
            print(f"AMITSESetup\tpassword\t{', '.join(had) or 'none'} -> none")
            continue
        if s.startswith("BootOrder="):
            # Only reorders existing entries, adds or removes nothing.
            loc = locs.get(("BootOrder", var_guid.get("BootOrder")))
            if not loc or d[loc[0] + 9] & 0x10:
                sys.exit("BootOrder is missing or has EXT_HDR")
            _, a, z = loc
            cur = [int.from_bytes(d[i:i + 2], "little") for i in range(a, z, 2)]
            new = [int(x, 16) for x in s.split("=", 1)[1].split(",")]
            if sorted(new) != sorted(cur):
                sys.exit(f"BootOrder must be a permutation of {[f'{x:04X}' for x in cur]}")
            w[a:z] = b"".join(x.to_bytes(2, "little") for x in new)
            allowed.update(range(a, z))
            print(f"BootOrder\t{','.join(f'{x:04X}' for x in cur)} -> {','.join(f'{x:04X}' for x in new)}")
            continue
        m = re.fullmatch(r"(\w+)\+0x([0-9A-Fa-f]+)=(\d+)", s)
        if not m:
            sys.exit(f"bad format '{s}', expected e.g. Setup+0x469=0 or BootOrder=0003,0002,0001,0004")
        var, off, val = m[1], int(m[2], 16), int(m[3])
        q = qs.get((var, off))
        if not q:
            sys.exit(f"{var}+0x{off:03X} is not in options.json of version {info['id']}")
        if q["opts"] and val not in q["opts"]:
            sys.exit(f"{q['prompt']}: {val} is not an allowed value {q['opts']}")
        if q["kind"] == "CheckBox" and val not in (0, 1):
            sys.exit(f"{q['prompt']}: checkbox takes only 0/1")
        if q["kind"] == "Numeric" and q["max"] and not q["min"] <= val <= q["max"]:
            sys.exit(f"{q['prompt']}: {val} out of range {q['min']}..{q['max']}")
        if val >= 1 << (8 * q["size"]):
            sys.exit(f"{q['prompt']}: {val} does not fit into {q['size']} B")
        loc = locs.get((var, q["guid"]))
        if not loc:
            sys.exit(f"variable {var} is not in the active NVRAM store")
        entry, start, end = loc
        if d[entry + 9] & 0x10:
            sys.exit(f"{var}: NVAR entry has EXT_HDR (possible checksum), not writing")
        a, z = start + off, start + off + q["size"]
        if z > end:
            sys.exit(f"{var}+0x{off:03X}: outside the variable data ({end - start} B)")
        old = int.from_bytes(d[a:z], "little")
        w[a:z] = val.to_bytes(q["size"], "little")
        allowed.update(range(a, z))
        print(f"{var}+0x{off:03X}\t{q['prompt']}\t{bd.fmt(old, q['opts'])} -> {bd.fmt(val, q['opts'])}")

    w = bytes(w)
    # Check independent of the writing above: parse the image again and verify that
    # only the requested bytes changed in all variables and nothing else in the flash.
    old_v, new_v = bd.nvars(d, *bd.active(d)), bd.nvars(w, *bd.active(w))
    assert old_v.keys() == new_v.keys(), "the list of variables changed"
    for k in old_v:
        o, n = old_v[k], new_v[k]
        start = locs[k][1]
        bad = [i for i in range(len(o)) if o[i] != n[i] and start + i not in allowed]
        assert len(o) == len(n) and not bad, f"{k[0]}: unexpected change at {bad[:5]}"
    outside = [i for i in range(len(d)) if d[i] != w[i] and i not in allowed]
    assert not outside, f"change outside the requested bytes: {outside[:5]}"
    open(dst, "wb").write(w)
    print(f"changed {sum(d[i] != w[i] for i in allowed)} B -> {dst}")


if __name__ == "__main__":
    main()
