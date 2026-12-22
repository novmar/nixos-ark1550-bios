#!/usr/bin/env bash
# Sestavi NixOS ISO s ark-bios -> ./result-iso/iso/ark-bios-nixos.iso
#
# Sestavuje se pres path: (ne git), aby flake videl local.nix s SSH klici
# a heslem, ktery v gitu zamerne neni. Bez local.nix je ISO jen s konzoli.
set -euo pipefail
cd "$(dirname "$0")/.."

[ -f local.nix ] || echo "!! local.nix chybi: ISO nebude mit SSH pristup (viz local.nix.example)" >&2
nix --extra-experimental-features "nix-command flakes" \
  build "path:$PWD#iso" --out-link result-iso
ls -l result-iso/iso/*.iso
