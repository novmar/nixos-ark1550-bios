#!/usr/bin/env bash
# Copies the ISO to a mounted Ventoy stick and makes it the default menu entry,
# which starts by itself after 3 s. Other ISOs on the stick stay.
#
#   scripts/ventoy-install.sh /run/media/$USER/Ventoy
#
# The Ventoy partition (exFAT, label "Ventoy") must be mounted read-write. From a
# running Ventoy-booted distribution it can only be mounted via /dev/mapper/sdX1.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
command -v jq >/dev/null || exec nix --extra-experimental-features "nix-command flakes" \
  develop "path:$repo" -c "$repo/scripts/ventoy-install.sh" "$@"

mnt=$(realpath "${1:?usage: $0 <mounted Ventoy partition>}")
iso=$repo/result-iso/iso/ark-bios-nixos.iso
name=ark-bios-nixos.iso
timeout=3

[ -f "$iso" ] || { echo "$iso is missing, run scripts/build-iso.sh first" >&2; exit 1; }
[ -d "$mnt/ventoy" ] || [ -n "$(ls "$mnt"/*.iso 2>/dev/null)" ] || \
  echo "!! $mnt does not look like a Ventoy partition (no ISO nor ventoy/), continuing" >&2

echo "==> copying the ISO"
cp "$iso" "$mnt/$name.tmp" && mv "$mnt/$name.tmp" "$mnt/$name"

echo "==> ventoy/ventoy.json: default $name, timeout ${timeout} s"
mkdir -p "$mnt/ventoy"
cfg="$mnt/ventoy/ventoy.json"
[ -f "$cfg" ] || echo '{}' > "$cfg"
# control is an array of {key: value} objects; our keys are replaced, the rest is kept.
jq --arg img "/$name" --arg t "$timeout" '
  .control = ((.control // [])
    | map(select((has("VTOY_DEFAULT_IMAGE") or has("VTOY_MENU_TIMEOUT")) | not))
    + [ { "VTOY_DEFAULT_IMAGE": $img }, { "VTOY_MENU_TIMEOUT": $t } ])
' "$cfg" > "$cfg.tmp" && mv "$cfg.tmp" "$cfg"
sync
cat "$cfg"
echo "==> done"
