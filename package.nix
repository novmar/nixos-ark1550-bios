{ lib, stdenvNoCC, python3, flashrom, kmod, util-linux, gawk, gnused, gnugrep, diffutils, coreutils }:

stdenvNoCC.mkDerivation {
  name = "ark-bios";
  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [ ./ark-bios.sh ./bios/biosdump.py ./bios/biosset.py ./bios/versions ];
  };
  installPhase = ''
    share=$out/share/ark-bios
    mkdir -p $share $out/bin
    cp bios/biosdump.py bios/biosset.py $share/
    cp -r bios/versions $share/
    substitute ark-bios.sh $out/bin/ark-bios --subst-var-by share $share \
      --subst-var-by path ${lib.makeBinPath [ python3 flashrom kmod util-linux gawk gnused gnugrep diffutils coreutils ]}
    chmod +x $out/bin/ark-bios
  '';
}
