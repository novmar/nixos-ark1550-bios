#!/usr/bin/env python3
"""Zmena hodnot BIOSu v dumpu flash (AMI Aptio 4, ARK-1550 / MIO-5271).

  biosset.py <dump.bin> <novy.bin> Setup+0x469=0 Timeout+0x000=3 ...
  biosset.py <dump.bin> <novy.bin> BootOrder=0003,0002,0001,0004
  biosset.py <dump.bin> <novy.bin> Password=clear
  biosset.py <dump.bin> <novy.bin> Version=mio5271-v110 ...   (jiny firmware odmitne)

Prepise bajty v datech posledniho platneho NVAR zaznamu promenne v aktivnim
NVRAM store. Verzi firmwaru pozna jako biosdump.py, velikost a povolene
hodnoty bere z jejiho options.json. Odmitne zaznam s EXT_HDR (muze nest
checksum). Nakonec overi, ze se v celem obrazu zmenily jen pozadovane bajty.

Zapis na stroji (jen BIOS region, flashrom sam porovna a overi):
  flashrom -p internal --ifd -i bios -w novy.bin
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
            # nastaveni je psane pro konkretni verzi (offsety); jiny firmware = nic
            if s[8:] != info["id"]:
                sys.exit(f"nastaveni je pro {s[8:]}, firmware v dumpu je {info['id']}")
            continue
        if s == "Password=clear":
            # AMITSESetup: 0-39 heslo uzivatele, 40-79 spravce (kodovane), 80 Quiet
            # Boot. Nuly = bez hesla: tak to vypada na ARK bez hesla i po clear
            # CMOS (ark2-02-po), kdy se BIOS na heslo nepta.
            loc = locs.get(("AMITSESetup", var_guid.get("AMITSESetup")))
            if not loc or d[loc[0] + 9] & 0x10 or loc[2] - loc[1] != 81:
                sys.exit("AMITSESetup chybi, ma EXT_HDR nebo necekanou delku")
            _, a, _ = loc
            had = [n for n, r in (("uzivatel", range(0, 40)), ("spravce", range(40, 80)))
                   if any(d[a + i] for i in r)]
            w[a:a + 80] = bytes(80)
            allowed.update(range(a, a + 80))
            print(f"AMITSESetup\theslo\t{', '.join(had) or 'zadne'} -> zadne")
            continue
        if s.startswith("BootOrder="):
            # Jen preusporadani existujicich polozek, nic nepridava ani neubira.
            loc = locs.get(("BootOrder", var_guid.get("BootOrder")))
            if not loc or d[loc[0] + 9] & 0x10:
                sys.exit("BootOrder chybi nebo ma EXT_HDR")
            _, a, z = loc
            cur = [int.from_bytes(d[i:i + 2], "little") for i in range(a, z, 2)]
            new = [int(x, 16) for x in s.split("=", 1)[1].split(",")]
            if sorted(new) != sorted(cur):
                sys.exit(f"BootOrder musi byt permutace {[f'{x:04X}' for x in cur]}")
            w[a:z] = b"".join(x.to_bytes(2, "little") for x in new)
            allowed.update(range(a, z))
            print(f"BootOrder\t{','.join(f'{x:04X}' for x in cur)} -> {','.join(f'{x:04X}' for x in new)}")
            continue
        m = re.fullmatch(r"(\w+)\+0x([0-9A-Fa-f]+)=(\d+)", s)
        if not m:
            sys.exit(f"spatny format '{s}', cekam napr. Setup+0x469=0 nebo BootOrder=0003,0002,0001,0004")
        var, off, val = m[1], int(m[2], 16), int(m[3])
        q = qs.get((var, off))
        if not q:
            sys.exit(f"{var}+0x{off:03X} neni v options.json verze {info['id']}")
        if q["opts"] and val not in q["opts"]:
            sys.exit(f"{q['prompt']}: {val} neni povolena hodnota {q['opts']}")
        if q["kind"] == "CheckBox" and val not in (0, 1):
            sys.exit(f"{q['prompt']}: checkbox bere jen 0/1")
        if q["kind"] == "Numeric" and q["max"] and not q["min"] <= val <= q["max"]:
            sys.exit(f"{q['prompt']}: {val} mimo rozsah {q['min']}..{q['max']}")
        if val >= 1 << (8 * q["size"]):
            sys.exit(f"{q['prompt']}: {val} se nevejde do {q['size']} B")
        loc = locs.get((var, q["guid"]))
        if not loc:
            sys.exit(f"promenna {var} neni v aktivnim NVRAM store")
        entry, start, end = loc
        if d[entry + 9] & 0x10:
            sys.exit(f"{var}: NVAR zaznam ma EXT_HDR (mozny checksum), nezapisuju")
        a, z = start + off, start + off + q["size"]
        if z > end:
            sys.exit(f"{var}+0x{off:03X}: mimo data promenne ({end - start} B)")
        old = int.from_bytes(d[a:z], "little")
        w[a:z] = val.to_bytes(q["size"], "little")
        allowed.update(range(a, z))
        print(f"{var}+0x{off:03X}\t{q['prompt']}\t{bd.fmt(old, q['opts'])} -> {bd.fmt(val, q['opts'])}")

    w = bytes(w)
    # Kontrola nezavisla na zapisu vyse: obraz znovu rozparsovat a overit, ze se
    # ve vsech promennych zmenily jen pozadovane bajty a nic jineho ve flash.
    old_v, new_v = bd.nvars(d, *bd.active(d)), bd.nvars(w, *bd.active(w))
    assert old_v.keys() == new_v.keys(), "zmenil se seznam promennych"
    for k in old_v:
        o, n = old_v[k], new_v[k]
        start = locs[k][1]
        bad = [i for i in range(len(o)) if o[i] != n[i] and start + i not in allowed]
        assert len(o) == len(n) and not bad, f"{k[0]}: neocekavana zmena na {bad[:5]}"
    outside = [i for i in range(len(d)) if d[i] != w[i] and i not in allowed]
    assert not outside, f"zmena mimo pozadovane bajty: {outside[:5]}"
    open(dst, "wb").write(w)
    print(f"zmeneno {sum(d[i] != w[i] for i in allowed)} B -> {dst}")


if __name__ == "__main__":
    main()
