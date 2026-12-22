#!/usr/bin/env bash
# ark-bios: nastaveni BIOSu Advantech ARK-1550 (MIO-5271) ze skriptu, bez
# klikani a bez clear CMOS. Verzi firmwaru pozna biosdump.py podle otisku kodu
# BIOSu; na neznamem firmwaru nic nezapise.
#
#   ark-bios stav          dump + co by "obnov" zmenil (nic nezapisuje)
#   ark-bios obnov [-y]    dump, zaloha, zapis nastaveni, overeni
#
# Co se zapise, je v /etc/ark-bios/nastaveni (NixOS volby ark1550.bios), jinou
# cestu jde dat v ARK_BIOS_NASTAVENI. Zalohy (dump pred/po, vypis nastaveni)
# jdou do /root/ark-bios/<mac>/<cas> a pri bootu z Ventoy flashky i na ni.
set -euo pipefail
export PATH=@path@:$PATH

share=@share@
conf=${ARK_BIOS_NASTAVENI:-/etc/ark-bios/nastaveni}
cmd=${1:-}; yes=${2:-}
case "$cmd" in stav|obnov) ;; *) sed -n '2,11p' "$0"; exit 1;; esac
[ "$(id -u)" = 0 ] || exec sudo "$0" "$@"
[ -r "$conf" ] || { echo "chybi $conf (NixOS volba ark1550.bios.enable)" >&2; exit 1; }
# radky Setup+0x19E=1, Password=clear, Version=...; komentare za #
mapfile -t nastaveni < <(sed 's/#.*//; s/[[:space:]]//g; /^$/d' "$conf")

iface=$(ls /sys/class/net | grep '^en' | sort | head -1)   # eno1 = LAN1
mac=$(tr -d : < "/sys/class/net/$iface/address")
work=/root/ark-bios/$mac/$(date +%F_%H%M%S)
mkdir -p "$work"

# lpc_ich a iTCO_wdt drzi oblast pameti, pres kterou flashrom cte SPI flash.
modprobe -r iTCO_wdt lpc_ich 2>/dev/null || true

echo "==> dump flash ($mac)"
flashrom -p internal -r "$work/pred.bin" >"$work/flashrom-cteni.log" 2>&1 \
  || { tail -5 "$work/flashrom-cteni.log"; exit 1; }
python3 "$share/biosdump.py" "$work/pred.bin" > "$work/pred-nastaveni.txt"

echo "==> zmeny proti $conf"
cp "$conf" "$work/nastaveni"
python3 "$share/biosset.py" "$work/pred.bin" "$work/novy.bin" "${nastaveni[@]}" | tee "$work/zmeny.txt"

save() {
  # Ventoy drzi /dev/sdX1 pres device-mapper; zapisovat jde jen pres /dev/mapper.
  # /dev/mapper/... se radi pred /dev/sdX1, a pres mapper to jde i za behu z Ventoy.
  dev=$(lsblk -rno PATH,LABEL,FSTYPE | awk '$2=="Ventoy" && $3=="exfat" {print $1}' | sort | head -1)
  [ -n "$dev" ] || { echo "    (Ventoy flashka nenalezena, zaloha jen v $work)"; return; }
  mnt=$(mktemp -d)
  if mount -t exfat "$dev" "$mnt" 2>/dev/null; then
    dst="$mnt/ark-bios/$mac/$(basename "$work")"
    if mkdir -p "$dst" && cp "$work"/* "$dst"/ && sync; then
      echo "    zaloha i na flashce: ark-bios/$mac/$(basename "$work")"
    else
      echo "    (na $dev nejde zapsat, zaloha jen v $work)"
    fi
    umount "$mnt"
  else
    echo "    ($dev nejde pripojit, zaloha jen v $work)"
  fi
  rmdir "$mnt"
}

if cmp -s "$work/pred.bin" "$work/novy.bin"; then
  echo "==> BIOS uz ma pozadovane nastaveni, neni co zapisovat"
  save; exit 0
fi
if [ "$cmd" = stav ]; then
  echo "==> nic nezapsano (ark-bios obnov to zapise)"
  save; exit 0
fi

if [ "$yes" != "-y" ]; then
  read -r -p "Zapsat do flash? Napis ano: " ok
  [ "$ok" = ano ] || { echo "nic nezapsano"; save; exit 1; }
fi

echo "==> zapis (jen BIOS region)"
flashrom -p internal --ifd -i bios -w "$work/novy.bin" >"$work/flashrom-zapis.log" 2>&1 \
  || { tail -5 "$work/flashrom-zapis.log"; save; exit 1; }
flashrom -p internal -r "$work/po.bin" >>"$work/flashrom-zapis.log" 2>&1
if cmp -s "$work/novy.bin" "$work/po.bin"; then
  python3 "$share/biosdump.py" "$work/po.bin" > "$work/po-nastaveni.txt"
  echo "==> HOTOVO, flash overena. Projevi se po restartu (reboot)."
else
  echo "!!! zpetne nactena flash se lisi od zapisovane, viz $work"; save; exit 1
fi
save
