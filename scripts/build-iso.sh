#!/usr/bin/env bash
# Builds the NixOS ISO with ark-bios -> ./result-iso/iso/ark-bios-nixos.iso
#
# Built via path: (not git) so the flake sees local.nix with the SSH keys and
# password, which is deliberately not in git. Without local.nix the ISO has console only.
set -euo pipefail
cd "$(dirname "$0")/.."

[ -f local.nix ] || echo "!! local.nix is missing: the ISO will have no SSH access (see local.nix.example)" >&2
nix --extra-experimental-features "nix-command flakes" \
  build "path:$PWD#iso" --out-link result-iso
ls -l result-iso/iso/*.iso
