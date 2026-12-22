#!/usr/bin/env bash
# ark-bios: set the BIOS of Advantech ARK-1550 (MIO-5271) from a script, without
# the setup UI and without clear CMOS. biosdump.py identifies the firmware
# version by the fingerprint of the BIOS code; on unknown firmware nothing is written.
#
#   ark-bios status        dump + what "apply" would change (writes nothing)
#   ark-bios apply [-y]    dump, backup, write the settings, verify
#
# What gets written is in /etc/ark-bios/settings (NixOS options ark1550.bios);
# another path can be given in ARK_BIOS_SETTINGS. Backups (dump before/after,
# settings listing) go to /root/ark-bios/<mac>/<time> and, when booted from a
# Ventoy stick, to the stick as well.
set -euo pipefail
export PATH=@path@:$PATH

share=@share@
conf=${ARK_BIOS_SETTINGS:-/etc/ark-bios/settings}
cmd=${1:-}; yes=${2:-}
case "$cmd" in status|apply) ;; *) sed -n '2,12p' "$0"; exit 1;; esac
[ "$(id -u)" = 0 ] || exec sudo "$0" "$@"
[ -r "$conf" ] || { echo "$conf is missing (NixOS option ark1550.bios.enable)" >&2; exit 1; }
# lines Setup+0x19E=1, Password=clear, Version=...; comments after #
mapfile -t settings < <(sed 's/#.*//; s/[[:space:]]//g; /^$/d' "$conf")

iface=$(ls /sys/class/net | grep '^en' | sort | head -1)   # eno1 = LAN1
mac=$(tr -d : < "/sys/class/net/$iface/address")
work=/root/ark-bios/$mac/$(date +%F_%H%M%S)
mkdir -p "$work"

# lpc_ich and iTCO_wdt hold the memory region flashrom reads the SPI flash through.
modprobe -r iTCO_wdt lpc_ich 2>/dev/null || true

echo "==> dump flash ($mac)"
flashrom -p internal -r "$work/before.bin" >"$work/flashrom-read.log" 2>&1 \
  || { tail -5 "$work/flashrom-read.log"; exit 1; }
python3 "$share/biosdump.py" "$work/before.bin" > "$work/before-settings.txt"

echo "==> changes against $conf"
cp "$conf" "$work/settings"
python3 "$share/biosset.py" "$work/before.bin" "$work/new.bin" "${settings[@]}" | tee "$work/changes.txt"

save() {
  # Ventoy holds /dev/sdX1 through device-mapper; writing works only via /dev/mapper.
  # /dev/mapper/... sorts before /dev/sdX1, and the mapper works even while running from Ventoy.
  dev=$(lsblk -rno PATH,LABEL,FSTYPE | awk '$2=="Ventoy" && $3=="exfat" {print $1}' | sort | head -1)
  [ -n "$dev" ] || { echo "    (no Ventoy stick found, backup only in $work)"; return; }
  mnt=$(mktemp -d)
  if mount -t exfat "$dev" "$mnt" 2>/dev/null; then
    dst="$mnt/ark-bios/$mac/$(basename "$work")"
    if mkdir -p "$dst" && cp "$work"/* "$dst"/ && sync; then
      echo "    backup also on the stick: ark-bios/$mac/$(basename "$work")"
    else
      echo "    (cannot write to $dev, backup only in $work)"
    fi
    umount "$mnt"
  else
    echo "    (cannot mount $dev, backup only in $work)"
  fi
  rmdir "$mnt"
}

if cmp -s "$work/before.bin" "$work/new.bin"; then
  echo "==> BIOS already has the requested settings, nothing to write"
  save; exit 0
fi
if [ "$cmd" = status ]; then
  echo "==> nothing written (ark-bios apply writes it)"
  save; exit 0
fi

if [ "$yes" != "-y" ]; then
  read -r -p "Write to flash? Type yes: " ok
  [ "$ok" = yes ] || { echo "nothing written"; save; exit 1; }
fi

echo "==> writing (BIOS region only)"
flashrom -p internal --ifd -i bios -w "$work/new.bin" >"$work/flashrom-write.log" 2>&1 \
  || { tail -5 "$work/flashrom-write.log"; save; exit 1; }
flashrom -p internal -r "$work/after.bin" >>"$work/flashrom-write.log" 2>&1
if cmp -s "$work/new.bin" "$work/after.bin"; then
  python3 "$share/biosdump.py" "$work/after.bin" > "$work/after-settings.txt"
  echo "==> DONE, flash verified. Takes effect after a restart (reboot)."
else
  echo "!!! flash read back differs from what was written, see $work"; save; exit 1
fi
save
