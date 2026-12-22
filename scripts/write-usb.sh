#!/usr/bin/env bash
# Zapise ISO na celou flashku (hybridni ISO, bootuje UEFI i legacy). Vsechno
# ostatni na flashce zmizi, vcetne Ventoy.
#
#   scripts/write-usb.sh /dev/sdX
set -euo pipefail
cd "$(dirname "$0")/.."

dev=${1:?pouziti: $0 /dev/sdX}
iso=result-iso/iso/ark-bios-nixos.iso
[ -f "$iso" ] || { echo "chybi $iso, nejdriv scripts/build-iso.sh" >&2; exit 1; }
[ -b "$dev" ] || { echo "$dev neni blokove zarizeni" >&2; exit 1; }

lsblk -o NAME,SIZE,MODEL,MOUNTPOINTS "$dev"
read -r -p "Smazat cely $dev a zapsat na nej ISO? Napis ano: " ok
[ "$ok" = ano ] || { echo "nic nezapsano"; exit 1; }
sudo dd if="$iso" of="$dev" bs=4M conv=fsync oflag=direct status=progress
sync
echo "==> hotovo"
