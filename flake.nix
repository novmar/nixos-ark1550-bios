{
  description = "Advantech ARK-1550 (MIO-5271, BIOS V1.10): back up and set the BIOS from a script, BIOS options as a NixOS module + NixOS ISO";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      lib = nixpkgs.lib;

      # IFR extraction from the Setup module (bios/extract.py); not in nixpkgs.
      ifrextractor = pkgs.rustPlatform.buildRustPackage rec {
        pname = "ifrextractor";
        version = "1.6.1";
        src = pkgs.fetchFromGitHub {
          owner = "LongSoft";
          repo = "IFRExtractor-RS";
          rev = "v${version}";
          hash = "sha256-Us9p/W5/fsk3gE9xUIDwbhILe/y9GGTkf1N+qKo1n5U=";
        };
        cargoHash = "sha256-Co8mzfZJRUCBSEXr65vWbQUtmXZSN1AMgLID/Zo9BVc=";
      };

      # Module only, without the ISO: for the option docs and the standard check.
      moduleOnly = modules: lib.nixosSystem {
        modules = [ self.nixosModules.default { nixpkgs.hostPlatform = system; } ] ++ modules;
      };
    in
    {
      nixosModules.default = ./module.nix;

      packages.${system} = {
        ark-bios = pkgs.callPackage ./package.nix { };
        default = self.packages.${system}.ark-bios;
        inherit ifrextractor;
        iso = self.nixosConfigurations.ark-bios-iso.config.system.build.isoImage;
        # nix build .#docs -> markdown with all BIOS options
        docs = (pkgs.nixosOptionsDoc {
          options = { inherit ((moduleOnly [ ]).options) ark1550; };
          transformOptions = o: o // { declarations = [ ]; };
        }).optionsCommonMark;
      };

      # The ISO settings must give exactly the fleet standard (formerly hardcoded in ark-bios.sh).
      checks.${system}.standard =
        let
          got = self.nixosConfigurations.ark-bios-iso.config.ark1550.bios.lines;
          want = [
            "Password=clear" "Setup+0x19E=1" "Setup+0x07F=1" "Setup+0x083=1" "Setup+0x080=1"
            "Setup+0x2A0=1" "Setup+0x1E1=1" "Setup+0x1E2=1" "Setup+0x1E3=1" "Setup+0x1E4=1"
            "Setup+0x469=0" "Setup+0x47A=1" "Setup+0x47C=2" "Timeout+0x000=3" "Setup+0x3F4=0"
            "Setup+0x3E1=0" "Setup+0x02C=0"
          ];
        in
        assert lib.assertMsg (lib.sort lib.lessThan got == lib.sort lib.lessThan want)
          "ISO settings ${toString got} != standard ${toString want}";
        pkgs.runCommand "standard-ok" { } "touch $out";

      devShells.${system}.default = pkgs.mkShell {
        packages = [
          (pkgs.python3.withPackages (ps: [ ps.uefi-firmware ]))
          ifrextractor pkgs.jq pkgs.flashrom pkgs.git
        ];
      };

      nixosConfigurations.ark-bios-iso = lib.nixosSystem {
        inherit system;
        modules = [ self.nixosModules.default ./iso.nix ];
      };
    };
}
