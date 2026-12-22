#!/usr/bin/env bash
# Nakopiruje ISO na pripojenou Ventoy flashku a nastavi ho jako vychozi
# polozku menu, ktera se po 3 s sama spusti. Ostatni ISO na flashce zustanou.
#
#   scripts/ventoy-install.sh /run/media/$USER/Ventoy
#
# Ventoy oddil (exFAT, label "Ventoy") musi byt pripojeny pro zapis. Z bezici
# Ventoy-bootovane distribuce jde pripojit jen pres /dev/mapper/sdX1.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
command -v jq >/dev/null || exec nix --extra-experimental-features "nix-command flakes" \
  develop "path:$repo" -c "$repo/scripts/ventoy-install.sh" "$@"

mnt=$(realpath "${1:?pouziti: $0 <pripojeny Ventoy oddil>}")
iso=$repo/result-iso/iso/ark-bios-nixos.iso
name=ark-bios-nixos.iso
timeout=3

[ -f "$iso" ] || { echo "chybi $iso, nejdriv scripts/build-iso.sh" >&2; exit 1; }
[ -d "$mnt/ventoy" ] || [ -n "$(ls "$mnt"/*.iso 2>/dev/null)" ] || \
  echo "!! $mnt nevypada jako Ventoy oddil (zadne ISO ani ventoy/), pokracuji" >&2

echo "==> kopiruji ISO"
cp "$iso" "$mnt/$name.tmp" && mv "$mnt/$name.tmp" "$mnt/$name"

echo "==> ventoy/ventoy.json: vychozi $name, timeout ${timeout} s"
mkdir -p "$mnt/ventoy"
cfg="$mnt/ventoy/ventoy.json"
[ -f "$cfg" ] || echo '{}' > "$cfg"
# control je pole objektu {klic: hodnota}; nase klice prepiseme, ostatni nechame.
jq --arg img "/$name" --arg t "$timeout" '
  .control = ((.control // [])
    | map(select((has("VTOY_DEFAULT_IMAGE") or has("VTOY_MENU_TIMEOUT")) | not))
    + [ { "VTOY_DEFAULT_IMAGE": $img }, { "VTOY_MENU_TIMEOUT": $t } ])
' "$cfg" > "$cfg.tmp" && mv "$cfg.tmp" "$cfg"
sync
cat "$cfg"
echo "==> hotovo"
