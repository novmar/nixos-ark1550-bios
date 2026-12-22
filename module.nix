# NixOS modul: nastaveni BIOSu ARK-1550 jako NixOS volby.
#
# Volby se generuji pri evaluaci z bios/versions/<verze>/options.json (vytazene
# bios/extract.py z firmwaru), popisy vlastnimi slovy z manual.json. Vysledek je
# /etc/ark-bios/nastaveni, ktery `ark-bios obnov` zapise do flash.
{ config, lib, pkgs, ... }:
let
  inherit (lib) mkOption types;
  cfg = config.ark1550.bios;

  versionsDir = ./bios/versions;
  versions = builtins.attrNames (lib.filterAttrs (_: t: t == "directory") (builtins.readDir versionsDir));
  dir = versionsDir + "/${cfg.version}";
  options = lib.importJSON (dir + "/options.json");
  manual = if builtins.pathExists (dir + "/manual.json") then lib.importJSON (dir + "/manual.json") else { options = [ ]; };

  # Popis z manualu: podle (menu, prompt), jinak podle promptu, je-li v manual.json jen jednou.
  byMenuPrompt = lib.listToAttrs (map (e: lib.nameValuePair "${e.menu}\n${e.prompt}" e) manual.options);
  byPrompt = lib.mapAttrs (_: builtins.head)
    (lib.filterAttrs (_: es: builtins.length es == 1) (lib.groupBy (e: e.prompt) manual.options));
  manualFor = q: byMenuPrompt."${q.menu}\n${q.prompt}" or byPrompt.${q.prompt} or null;

  # OneOf bez hodnot (Boot Option #%d, System Language...) plni BIOS za behu, nastavit nejdou.
  settable = q: !(q.kind == "OneOf" && q.opts == { });
  qs = builtins.filter settable options;

  values = q: lib.sort (a: b: a.value < b.value)
    (lib.mapAttrsToList (v: label: { value = lib.toInt v; inherit label; }) q.opts);
  byLabel = q: let ls = map (x: x.label) (values q); in lib.length (lib.unique ls) == lib.length ls;
  typeOf = q:
    if q.kind == "CheckBox" then types.bool
    else if q.kind == "Numeric" then types.ints.between q.min q.max
    else if byLabel q then types.enum (map (x: x.label) (values q))
    else types.enum (map (x: x.value) (values q));
  toInt = q: v:
    if q.kind == "CheckBox" then (if v then 1 else 0)
    else if builtins.isString v then (lib.findFirst (x: x.label == v) null (values q)).value
    else v;
  show = q: v:
    if v == null then "neuvedena"
    else if q.kind == "CheckBox" then lib.boolToString (v != 0)
    else if q.kind == "OneOf" && byLabel q && q.opts ? ${toString v} then ''`"${q.opts.${toString v}}"`''
    else "`${toString v}`";
  loc = q: "${q.var}+0x${lib.fixedWidthString 3 "0" (lib.toHexString q.off)}";
  md = lib.escape [ "\\" "`" "*" "_" "<" ">" "[" "]" ];

  describe = q:
    let m = manualFor q; in
    lib.concatStringsSep "\n\n" (lib.filter (s: s != "") [
      "**${md q.prompt}** (menu ${if q.menu == "" then "bez titulku" else md q.menu}), `${loc q}`, ${toString q.size} B."
      (lib.optionalString (m != null)
        (m.description + lib.optionalString (m.page or null != null) " (manual str. ${toString m.page})"))
      (lib.optionalString (q.help != "") "Napoveda BIOSu: ${md q.help}")
      "Tovarni hodnota: ${show q q.default}."
      (lib.optionalString (q.kind == "OneOf") ("Hodnoty:\n" + lib.concatMapStrings (x:
        "\n- ${if byLabel q then ''`"${x.label}"`'' else "`${toString x.value}` (${md x.label})"} = ${toString x.value}"
        + lib.optionalString (m != null && m.values ? ${x.label}) ": ${m.values.${x.label}}") (values q)))
    ]);

  # Zapisy pro biosset.py, poradi jako v setupu; note jde jako komentar do souboru.
  entries = lib.optional cfg.clearPassword { line = "Password=clear"; note = "heslo spravce i uzivatele pryc"; }
    ++ lib.concatMap (q: let v = cfg.settings.${q.key}; i = toInt q v; in
      lib.optional (v != null) {
        line = "${loc q}=${toString i}";
        note = "${lib.optionalString (q.menu != "") "${q.menu} / "}${q.prompt} = ${if q.kind == "CheckBox" then lib.boolToString v else q.opts.${toString i} or (toString i)}";
      }) qs;
in
{
  options.ark1550.bios = {
    enable = lib.mkEnableOption "ark-bios a /etc/ark-bios/nastaveni (zaloha a nastaveni BIOSu ARK-1550)";

    version = mkOption {
      type = types.enum versions;
      default = "mio5271-v110";
      description = ''
        Verze firmwaru (adresar v bios/versions). Offsety voleb plati jen pro ni;
        `ark-bios` na jinem firmwaru nic nezapise.
      '';
    };

    clearPassword = mkOption {
      type = types.bool;
      default = false;
      description = "Smazat heslo spravce i uzivatele (promenna AMITSESetup).";
    };

    settings = mkOption {
      type = types.submodule {
        options = lib.listToAttrs (map (q: lib.nameValuePair q.key (mkOption {
          type = types.nullOr (typeOf q);
          default = null;
          description = describe q;
        })) qs);
      };
      default = { };
      description = ''
        Volby setupu BIOSu. Klic je slug promptu, pri kolizi doplneny o menu,
        pripadne o offset. `null` = hodnotu v BIOSu nemenit.
      '';
    };

    lines = mkOption {
      type = types.listOf types.str;
      readOnly = true;
      description = "Vysledne zapisy pro biosset.py (`Setup+0x19E=1`, `Password=clear`).";
    };
  };

  config = {
    ark1550.bios.lines = map (e: e.line) entries;
    environment = lib.mkIf cfg.enable {
      systemPackages = [ (pkgs.callPackage ./package.nix { }) ];
      etc."ark-bios/nastaveni".text = ''
        # Generovano NixOS modulem ark1550.bios, cte `ark-bios obnov`.
        Version=${cfg.version}
      '' + lib.concatMapStrings (e: "${e.line}  # ${e.note}\n") entries;
    };
  };
}
