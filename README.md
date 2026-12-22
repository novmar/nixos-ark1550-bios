# nixos-ark1550-bios

*Back up and set the BIOS of Advantech ARK-1550 (MIO-5271, BIOS V1.10) from Linux, without the setup UI and without clear CMOS. Every BIOS setup option is a NixOS option; a NixOS ISO writes the chosen values. Docs are in Czech.*

Záloha a nastavení BIOSu Advantech ARK-1550 přímo ze systému: přečte SPI flash, ukáže všechny volby setupu, zapíše vybrané hodnoty, smaže heslo správce a celé to ověří. Každá volba setupu je NixOS volba s tovární hodnotou a povolenými hodnotami; co se nastaví v Nixu, to `ark-bios obnov` zapíše. Pro desítky kusů bez klikání v BIOSu.

## Rychle

```sh
scripts/build-iso.sh                 # -> result-iso/iso/ark-bios-nixos.iso (nix build .#iso)
scripts/write-usb.sh /dev/sdX        # dd ISO na celou flashku (UEFI i legacy boot)
```

Na ARK nabootuj z flashky, pak:

```sh
ark-bios stav        # dump + co by se změnilo, nic nezapíše
ark-bios obnov       # záloha, zápis nastavení, smazání hesla, ověření (zeptá se "ano")
ark-bios obnov -y    # totéž bez dotazu
reboot               # BIOS si hodnoty načte při startu
```

Co se zapíše, je v `/etc/ark-bios/nastaveni` (generuje ho NixOS modul, viz níže). Zálohy (dump flash před a po, výpis nastavení) jdou do `/root/ark-bios/<MAC>/<čas>/`; při bootu z Ventoy flashky i na ni do `ark-bios/<MAC>/<čas>/`. Na flashku zapsanou přes `dd` (iso9660, jen pro čtení) se zálohy neukládají, stáhni si je přes SSH.

Alternativa: `scripts/ventoy-install.sh /run/media/$USER/Ventoy` nakopíruje ISO na Ventoy flashku jako výchozí položku (3 s). **Netestované.**

## Co se nastaví v ISO

Standard flotily je v [`iso.nix`](iso.nix) (`ark1550.bios.settings`):

| Volba | Hodnota |
|---|---|
| Heslo správce i uživatele | žádné |
| Restore AC Power Loss | Power On |
| LAN1 / LAN2 PXE Rom | Enabled |
| Wake on LAN, PCIE Wake From S5 | Enabled |
| SATA Hot Plug, porty 0–3 | Enabled (bez toho BIOS vypne SATA řadič, když při startu nenajde disk) |
| Boot option filter | UEFI and Legacy |
| Console Redirection COM1 | Enabled, VT-UTF8, 115200 8N1 |
| Setup Prompt Timeout | 3 s |
| EC Watch Dog, AMT WatchDog, Wake system with Fixed Time | vypnuto |

Pořadí bootu se nemění, záleží na disku konkrétního kusu (ručně jde `biosset.py … BootOrder=…`).

## NixOS modul

`nixosModules.default` jde použít i mimo ISO, třeba na stroji, který na ARK běží:

```nix
{
  inputs.ark1550-bios.url = "github:novmar/nixos-ark1550-bios";

  outputs = { nixpkgs, ark1550-bios, ... }: {
    nixosConfigurations.ark = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ark1550-bios.nixosModules.default
        {
          ark1550.bios = {
            enable = true;                       # ark-bios + /etc/ark-bios/nastaveni
            version = "mio5271-v110";            # výchozí
            clearPassword = true;
            settings = {
              restore-ac-power-loss = "Power On";  # OneOf -> enum popisků
              console-redirection-0x47a = true;    # CheckBox -> bool
              setup-prompt-timeout = 3;            # Numeric -> ints.between min max
            };
          };
        }
      ];
    };
  };
}
```

- Klíč je slug promptu; když se prompt opakuje, doplní se menu (`hot-plug-pci-express-root-port-1`), a když ani to nestačí, offset (`hot-plug-0x1e1`, `console-redirection-0x47a`).
- `null` (výchozí) = hodnotu v BIOSu nechat, jak je.
- Popis každé volby: menu, nápověda z BIOSu, tovární hodnota, povolené hodnoty, proměnná a offset, u 158 voleb i vysvětlení vlastními slovy podle manuálu s číslem stránky.
- Výsledný seznam zápisů je v `config.ark1550.bios.lines`.
- Volby, které BIOS plní až za běhu (Boot Option #%d, System Language…), v modulu nejsou.

**Všechny volby:** [docs/options.md](docs/options.md), znovu vygenerovat `nix build .#docs && cp result docs/options.md`.

## Nástroje

Všechno jde z `nix develop` (Python s `uefi-firmware`, IFRExtractor-rs, jq, flashrom).

- `bios/biosdump.py <dump.bin> [--tabulka]`: všech 1083 voleb setupu s hodnotami; s `--tabulka` TSV s menu, tovární hodnotou, povolenými hodnotami a nápovědou. `diff` dvou výpisů = co se v BIOSu změnilo.
- `bios/biosset.py <dump.bin> <nový.bin> Setup+0x19E=1 … | BootOrder=… | Password=clear | Version=…`: upraví obraz offline. Hlídá povolené hodnoty, píše do posledního platného NVAR záznamu v aktivním úložišti, odmítne záznam s EXT_HDR a ověří, že se změnily jen požadované bajty.
- Zápis: `flashrom -p internal --ifd -i bios -w nový.bin` (jen BIOS region, flashrom sám ověří).
- `bios/extract.py <dump.bin> <id>`: vytáhne z dumpu data verze BIOSu (viz níže).

Na NixOS nebo jiném Linuxu je potřeba uvolnit `lpc_ich` a `iTCO_wdt` (`modprobe -r iTCO_wdt lpc_ich`), jinak `flashrom` na flash nedosáhne. `ark-bios` to dělá sám, ISO je má zablokované.

## Verze BIOSu

Data jedné verze jsou v `bios/versions/<id>/`:

- `info.json`: co se dá z firmwaru zjistit (AMI `$FID`, SMBIOS typ 0, text při startu, jméno ROM, regiony flash, NVRAM, proměnné, verze IFRExtractoru) a **otisk** SHA-256 kódu BIOSu, podle kterého skripty verzi poznají;
- `options.json`: všechny volby setupu (menu, prompt, nápověda, typ, proměnná, offset, velikost, hodnoty, tovární hodnota, min/max), vygenerované z IFR Setup modulu a StdDefaults;
- `manual.json`: popisy voleb vlastními slovy podle manuálu Advantech, odkazy na manuál a BIOS (psané ručně, nepovinné).

`biosdump.py`, `biosset.py` i `ark-bios` porovnají dump se všemi `info.json`; neznámý firmware odmítnou.

Zatím je tu jen `mio5271-v110`: ARK-1550 / MIO-5271, AMI Aptio 4.6.5, BIOS V1.10 (04/21/2014, `C500X005.ROM`), ověřeno na třech kusech se shodným kódem BIOSu.

### Nová verze BIOSu

1. Přečti celou flash: `modprobe -r iTCO_wdt lpc_ich; flashrom -p internal -r dump.bin` (16 MB).
2. `nix develop -c bios/extract.py dump.bin <deska>-v<verze> --board <deska>` zapíše `bios/versions/<id>/options.json` a `info.json`.
3. Ověř otisk na druhém dumpu (jiný kus nebo stejný kus po uložení nastavení v setupu): `bios/biosdump.py dump2.bin` musí verzi poznat.
4. Volitelně `manual.json` (formát jako u `mio5271-v110`, popisy vlastními slovy); `extract.py` vypíše položky, které k žádné volbě nesedí.
5. `nix build .#docs && cp result docs/options.md`, commit. V NixOS pak `ark1550.bios.version = "<id>"`.

## Kontroly

```sh
nix flake check   # mj. checks.standard: nastavení z ISO = dnešní standard flotily
```

Proti dumpům (ty v repu nejsou): `biosset.py` s řádky z `/etc/ark-bios/nastaveni` nad dumpem před zápisem dá bajtově stejný obraz jako dump po zápisu starším skriptem.

## Bezpečnost

- **Jen pro známý firmware.** Skripty ověřují SHA-256 kódu BIOSu (u V1.10 `0xC50000`–konec, za NVRAM). Na jiném kusu nebo verzi nic nevypíšou ani nezapíšou. `/etc/ark-bios/nastaveni` navíc nese `Version=`, takže nastavení pro jinou verzi se nezapíše.
- BIOS Lock musí zůstat vypnutý (je to výchozí stav), jinak zápis z Linuxu nejde.
- Krajní případ: obnova přes clear CMOS (přepínač SW3) nebo přeprogramování SPI flash ze zálohy programátorem.

## Přístup do ISO

SSH klíče a heslo roota se zadávají v `local.nix` (viz `local.nix.example`). Soubor v gitu není a `build-iso.sh` sestavuje přes `path:`, aby ho flake viděl. Bez něj má ISO jen konzoli (HDMI/VGA, COM1).

## Jak to funguje

AMI Aptio 4 ukládá nastavení setupu do proměnné `Setup` v NVRAM (formát `NVAR`) ve dvou úložištích A/B ve flash. Aktivní je to bez příznaku MARKED_FOR_UPDATE ve FFS hlavičce. Změna se zapíše přepsáním bajtů v posledním platném záznamu řetězce aktualizací. Heslo je v `AMITSESetup` (81 B: 0–39 uživatel, 40–79 správce, 80 Quiet Boot), nuly = bez hesla.

## Zdroje a licence

- Kód: MIT ([LICENSE](LICENSE)).
- `options.json` a `info.json` jsou strojově vygenerované z firmwaru (názvy voleb, nápověda, hodnoty, offsety); samotný firmware, IFR ani StdDefaults v repu nejsou, `extract.py` je vytáhne z tvého vlastního dumpu.
- Popisy v `manual.json` jsou vlastními slovy podle [ARK-1550 User Manual, ed. 2](https://advdownload.advantech.com/productfile/Downloadfile4/1-1CBEQUH/ARK-1550_User%20Manual(EN)_ed.2.PDF) (kapitola 3, str. 21–51), u každé volby je číslo stránky.
- BIOS ke stažení Advantech pro ARK-1550 veřejně nenabízí; novější verze (V1.17) existuje, ale ROM není k dispozici.
- IFR extrakce: [IFRExtractor-RS](https://github.com/LongSoft/IFRExtractor-RS), parsování firmwaru: [uefi-firmware-parser](https://github.com/theopolis/uefi-firmware-parser).
