#!/usr/bin/env bash
# Writes the ISO to a whole USB stick (hybrid ISO, boots UEFI and legacy).
# Everything else on the stick is lost, Ventoy included.
#
#   scripts/write-usb.sh /dev/sdX
set -euo pipefail
cd "$(dirname "$0")/.."

dev=${1:?usage: $0 /dev/sdX}
iso=result-iso/iso/ark-bios-nixos.iso
[ -f "$iso" ] || { echo "$iso is missing, run scripts/build-iso.sh first" >&2; exit 1; }
[ -b "$dev" ] || { echo "$dev is not a block device" >&2; exit 1; }

lsblk -o NAME,SIZE,MODEL,MOUNTPOINTS "$dev"
read -r -p "Erase all of $dev and write the ISO to it? Type yes: " ok
[ "$ok" = yes ] || { echo "nothing written"; exit 1; }
sudo dd if="$iso" of="$dev" bs=4M conv=fsync oflag=direct status=progress
sync
echo "==> done"
