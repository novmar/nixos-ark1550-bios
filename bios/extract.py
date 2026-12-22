#!/usr/bin/env python3
"""Extract the data of one BIOS version from a flash dump for the other scripts and the NixOS module.

  nix develop -c bios/extract.py <full.bin> <id> [--board MIO-5271]

Writes bios/versions/<id>/options.json (all setup options: menu, help,
variable+offset, allowed values, factory value) and info.json (what can be
learned from the firmware: version, date, flash regions, NVRAM, fingerprint of
the BIOS code used for identification). Only these two JSON files go into git;
neither the IFR nor StdDefaults from the firmware do.

The Setup module (FFS 899407D7-...) goes through IFRExtractor-rs, factory values
come from StdDefaults (FFS 9221315B-..., the same that clear CMOS loads). The
optional versions/<id>/manual.json (descriptions in our own words based on the
manual) is only checked for which options it belongs to; the NixOS module joins it.
"""
import glob, hashlib, json, os, re, struct, subprocess, sys, tempfile, uuid

from uefi_firmware import uefi

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import biosdump as bd

SETUP_FFS = "899407d7-99fe-43d8-9a21-79ec328cac21"
STD_DEFAULTS_FFS = "9221315b-30bb-46b5-813e-1b1bf4712bd3"
NVAR_STORE_FFS = "cef5b9a3-476d-497f-9fdc-e98143e0422c"   # first file in the NVRAM FV
IFD_SIG = 0x0FF0A55A
IFD_REGIONS = ["descriptor", "bios", "me", "gbe", "platform-data"]


def files(d):
    """Yield (FV offset, FFS file guid, UI name, [sections]) for all FFS in the image, nested too."""
    def walk(o):
        yield o
        for c in getattr(o, "objects", None) or []:
            if c is not None:
                yield from walk(c)
    pos = 0
    while (i := d.find(b"_FVH", pos)) >= 0:
        pos = i + 4
        fv = uefi.FirmwareVolume(d[i - 40:], name=i - 40)
        if not fv.valid_header or not fv.process():
            continue
        for f in walk(fv):
            if isinstance(f, uefi.FirmwareFile):
                secs = [s for s in walk(f) if isinstance(s, uefi.FirmwareFileSystemSection)]
                ui = [s.data.decode("utf-16le", "replace").rstrip("\0") for s in secs if s.type == 0x15]
                yield i - 40, uefi.sguid(f.guid), (ui or [""])[0], secs


def run_ifrextractor(section_data):
    """IFR text of all forms (as one file), IFRExtractor version."""
    with tempfile.TemporaryDirectory() as t:
        p = os.path.join(t, "setup.bin")
        open(p, "wb").write(section_data)
        # "No IFR data found" exits non-zero; the result is judged by the output files
        subprocess.run(["ifrextractor", p], cwd=t, stdout=subprocess.DEVNULL)
        outs = glob.glob(p + ".*.uefi.ifr.txt")
        # setup.bin.<form>.<strings>.en-US.uefi.ifr.txt, ordered by form number
        outs.sort(key=lambda f: int(f[len(p) + 1:].split(".")[0]))
        text = "".join(open(f, encoding="utf-8", errors="replace").read() for f in outs)
    m = re.match(r"Program version: ([^,]+)", text)
    return text, m and m[1]


def questions(ifr_lines):
    """Yield dict(form, prompt, help, kind, var, guid, off, size, opts, default, min, max)."""
    stores, q, form = {}, None, ""
    for line in ifr_lines:
        s = line.strip()
        if s.startswith("FormSet Guid"):
            stores = {}
        m = re.match(r'Form FormId: 0x[0-9A-F]+, Title: "([^"]*)"', s)
        if m:
            form = m[1].strip()
            continue
        m = re.match(r'VarStore(?:Efi)? Guid: ([0-9A-F-]+), VarStoreId: (0x[0-9A-F]+).*?Size: (0x[0-9A-F]+).*Name: "([^"]*)"', s)
        if m:
            stores[int(m[2], 16)] = (m[4], m[1])
            continue
        m = re.match(r'(OneOf|CheckBox|Numeric) Prompt: "([^"]*)", Help: "([^"]*)".*VarStoreId: (0x[0-9A-F]+), VarOffset: (0x[0-9A-F]+)(?:.*Size: (\d+))?', s)
        if m:
            if q: yield q
            vs = stores.get(int(m[4], 16))
            q = None
            if vs and m[2].strip():
                default = None
                if m[1] == "CheckBox":
                    dm = re.search(r"Default: (Enabled|Disabled)", s)
                    default = dm and int(dm[1] == "Enabled")
                mm = re.search(r"Min: (0x[0-9A-F]+), Max: (0x[0-9A-F]+)", s)
                q = dict(form=form, prompt=m[2].strip(), help=m[3].strip(), kind=m[1], var=vs[0], guid=vs[1],
                         off=int(m[5], 16), size=int(m[6]) // 8 if m[6] else 1, opts={}, default=default,
                         min=int(mm[1], 16) if mm else None, max=int(mm[2], 16) if mm else None)
            continue
        m = re.match(r'OneOfOption Option: "([^"]*)" Value: (\d+)(.*)', s)
        if m and q:
            # For Numeric, IFRExtractor prints the default value as a OneOfOption - not a choice.
            if q["kind"] != "Numeric":
                q["opts"][int(m[2])] = m[1].strip()
            if "Default" in m[3] and q["default"] is None:
                q["default"] = int(m[2])
            continue
    if q: yield q


def slug(s):
    return re.sub(r"[^a-z0-9]+", "-", s.lower()).strip("-")


def assign_keys(qs):
    """NixOS option key: slug of the prompt; on collision + slug of the menu; if still not unique, + offset."""
    def at(q):
        return ("" if q["var"] == "Setup" else slug(q["var"]) + "-") + f"0x{q['off']:03x}"
    groups = {}
    for q in qs:
        groups.setdefault(slug(q["prompt"]) or at(q), []).append(q)
    for base, g in groups.items():
        if len(g) == 1:
            g[0]["key"] = base
            continue
        sub = {}
        for q in g:
            sub.setdefault(f"{base}-{slug(q['menu'])}" if q["menu"] else None, []).append(q)
        for k, sg in sub.items():
            for q in sg:
                q["key"] = k if k and len(sg) == 1 else f"{base}-{at(q)}"
    keys = [q["key"] for q in qs]
    assert len(set(keys)) == len(keys), "duplicate keys"


def std_defaults(sections):
    """{(name, guid): bytes} from StdDefaults: NVAR "StdDefaults" holding more NVARs + a GUID store."""
    for s in sections:
        if s.type != 0x19:
            continue
        outer = bd.nvar_locs(s.data, 0, len(s.data))
        for (name, _), (_, a, z) in outer.items():
            if name == "StdDefaults":
                return bd.nvars(s.data, a, z - a)
    sys.exit("StdDefaults without NVAR StdDefaults")


def smbios_type0(blobs):
    """Default SMBIOS type 0 (vendor, version, date) built into the firmware."""
    for b in blobs:
        for m in re.finditer(rb"\x00([\x12-\x20])..\x01\x02..\x03", b, re.S):
            st = b[m.start() + m[1][0]:].split(b"\0")[:3]
            if all(st) and all(x.isascii() for x in st):
                return dict(zip(["vendor", "version", "release_date"], (x.decode() for x in st)))
    return None


def amifid(blobs):
    """AMI $FID (FW_VERSION): BIOS tag, GUID, core and project version, build time, OEM id."""
    for b in blobs:
        i = b.find(b"$FID")
        if i < 0 or b[i + 4] != 4:
            continue
        p = i + 7
        txt = lambda n: b[p:p + n].split(b"\0")[0].decode("ascii", "replace")
        tag = txt(9); p += 9
        guid = str(uuid.UUID(bytes_le=b[p:p + 16])).upper(); p += 16
        ver = []
        for _ in range(4):
            ver.append(txt(3)); p += 3
        y, mo, dd, hh, mi, ss = struct.unpack_from("<HBBBBB", b, p); p += 7 + 2
        oem = txt(6); p += 6
        return dict(bios_tag=tag, firmware_guid=guid, core_version=f"{ver[0]}.{ver[1]}",
                    project_version=f"{ver[2]}.{ver[3]}",
                    build=f"{y:04}-{mo:02}-{dd:02} {hh:02}:{mi:02}:{ss:02}", oem_id=oem,
                    oem_table_id=b[p:p + 8].split(b"\0")[0].decode("ascii", "replace"))
    return None


def sign_on(blobs):
    """Text the BIOS prints at startup ($SGN$; without format strings)."""
    for b in blobs:
        for m in re.finditer(rb"\$SGN\$", b):
            st = [x.decode("ascii", "replace").strip("* ") for x in b[m.end() + 3:m.end() + 400].split(b"\0")[:2]]
            st = [x for x in st if x and "%" not in x]
            if st:
                return st
    return None


def flash_regions(d):
    if struct.unpack_from("<I", d, 0x10)[0] != IFD_SIG:
        return None
    frba = ((struct.unpack_from("<I", d, 0x14)[0] >> 16) & 0xFF) << 4
    out = {}
    for i, name in enumerate(IFD_REGIONS):
        v = struct.unpack_from("<I", d, frba + 4 * i)[0]
        base, limit = (v & 0x7FFF) << 12, ((v >> 16) & 0x7FFF) << 12 | 0xFFF
        if base <= limit:
            out[name] = [f"0x{base:06X}", f"0x{limit + 1:06X}"]
    return out


def nvram_stores(d):
    """[(offset, length)] of FVs whose first file is an NVAR store."""
    out = []
    for m in re.finditer(b"_FVH", d):
        b = m.start() - 40
        if b < 0:
            continue
        ln = struct.unpack_from("<Q", d, b + 32)[0]
        h = b + struct.unpack_from("<H", d, b + 48)[0]
        if b + ln <= len(d) and str(uuid.UUID(bytes_le=d[h:h + 16])) == NVAR_STORE_FFS:
            out.append((b, ln))
    return out


def main():
    args = sys.argv[1:]
    board = None
    if "--board" in args:
        i = args.index("--board"); board = args[i + 1]; del args[i:i + 2]
    if len(args) != 2:
        sys.exit(__doc__)
    dump, vid = args
    d = open(dump, "rb").read()
    outdir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "versions", vid)

    ffs = list(files(d))
    blobs = [s.data for *_, secs in ffs for s in secs]
    setup = [secs for _, g, _, secs in ffs if g == SETUP_FFS]
    std = [secs for _, g, _, secs in ffs if g == STD_DEFAULTS_FFS]
    if not setup or not std:
        sys.exit(f"the dump lacks the Setup module ({SETUP_FFS}) or StdDefaults ({STD_DEFAULTS_FFS})")

    # The IFR is in one of the Setup module sections (on Aptio 4 freeform 0x18 with HII packages).
    ifr = ifr_ver = ifr_src = None
    for s in setup[0]:
        if s.type in (0x10, 0x18, 0x19):
            text, ver = run_ifrextractor(s.data)
            if "FormSet Guid" in text:
                ifr, ifr_ver, ifr_src = text, ver, s.data
                break
    if not ifr:
        sys.exit("IFRExtractor found nothing in the Setup module")

    defaults = std_defaults(std[0])
    # Deduplication: each option appears in the IFR several times (hidden summary form
    # without a title + the real menu); order by first occurrence, menu from the first titled one.
    qs = {}
    for q in questions(ifr.splitlines()):
        k = (q["prompt"], q["var"], q["off"])
        if k not in qs or (not qs[k]["form"] and q["form"]):
            qs[k] = q if k not in qs else {**qs[k], "form": q["form"]}
    opts = []
    for q in qs.values():
        # Factory value: StdDefaults (what clear CMOS loads), only for Setup; otherwise the IFR default.
        std_var = defaults.get(("Setup", q["guid"])) if q["var"] == "Setup" else None
        default = int.from_bytes(std_var[q["off"]:q["off"] + q["size"]], "little") \
            if std_var and q["off"] + q["size"] <= len(std_var) else q["default"]
        opts.append(dict(key=None, menu=q["form"], prompt=q["prompt"], help=q["help"], kind=q["kind"],
                         var=q["var"], guid=q["guid"], off=q["off"], size=q["size"],
                         opts={str(k): v for k, v in q["opts"].items()}, default=default,
                         min=q["min"], max=q["max"]))
    assign_keys(opts)

    variables = sorted({(m[3], m[1], int(m[2], 16)) for m in re.finditer(
        r'VarStore(?:Efi)? Guid: ([0-9A-F-]+), VarStoreId: 0x[0-9A-F]+.*?Size: (0x[0-9A-F]+).*Name: "([^"]*)"', ifr)})

    # Fingerprint for identifying the version: BIOS code from the first FV after NVRAM to
    # the end of flash. NVRAM (A/B + the empty block after them) changes on every settings save.
    stores = nvram_stores(d)
    if not stores:
        sys.exit("no NVAR store in the dump")
    code_start = min(o for o, *_ in ffs if o > stores[0][0] and o not in {b for b, _ in stores})
    info = dict(
        id=vid,
        board=board,
        rom_name=sorted({m.decode() for m in re.findall(rb"[A-Z0-9_]{1,8}\.ROM(?=\0)", d)}),
        sign_on=sign_on(blobs),
        smbios_bios=smbios_type0(blobs),
        ami_fid=amifid(blobs),
        flash_size=len(d),
        flash_regions=flash_regions(d),
        fw_code=dict(start=f"0x{code_start:06X}", end=f"0x{len(d):06X}",
                     sha256=hashlib.sha256(d[code_start:]).hexdigest()),
        nvram=dict(ffs=NVAR_STORE_FFS.upper(), area=[f"0x{stores[0][0]:06X}", f"0x{code_start:06X}"],
                   store_size=f"0x{stores[0][1]:X}"),
        variables=[dict(name=n, guid=g, size=s) for n, g, s in variables],
        setup_module=dict(ffs=SETUP_FFS.upper(), ifr_sha256=hashlib.sha256(ifr_src).hexdigest()),
        std_defaults=dict(ffs=STD_DEFAULTS_FFS.upper(), variables=sorted(f"{n} {g}" for n, g in defaults)),
        ifrextractor=ifr_ver,
        options=len(opts),
    )
    manual_p = os.path.join(outdir, "manual.json")
    if os.path.exists(manual_p):
        man = json.load(open(manual_p, encoding="utf-8"))
        info["manual"], info["bios_download"] = man.get("manual"), man.get("bios_download")
        by_mp = {(o["menu"], o["prompt"]) for o in opts}
        prompts = {o["prompt"] for o in opts}
        counts = {}
        for e in man.get("options", []):
            counts[e["prompt"]] = counts.get(e["prompt"], 0) + 1
        for e in man.get("options", []):
            # same rule as the NixOS module: (menu, prompt), else prompt if it occurs once in manual.json
            if (e["menu"], e["prompt"]) not in by_mp and not (e["prompt"] in prompts and counts[e["prompt"]] == 1):
                print(f"manual.json: '{e['menu']}' / '{e['prompt']}' matches no option", file=sys.stderr)

    os.makedirs(outdir, exist_ok=True)
    for name, obj in (("options.json", opts), ("info.json", info)):
        with open(os.path.join(outdir, name), "w", encoding="utf-8") as f:
            json.dump(obj, f, ensure_ascii=False, indent=1)
            f.write("\n")
    nomenu = sum(not o["menu"] for o in opts)
    print(f"{outdir}: {len(opts)} options ({nomenu} without menu), BIOS code {info['fw_code']['start']}-end "
          f"sha256 {info['fw_code']['sha256'][:12]}...", file=sys.stderr)


if __name__ == "__main__":
    main()
