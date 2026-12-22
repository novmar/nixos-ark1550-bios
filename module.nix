# NixOS module: ARK-1550 BIOS settings as NixOS options.
#
# Options are generated at evaluation time from bios/versions/<version>/options.json
# (extracted from the firmware by bios/extract.py), descriptions in our own words come
# from manual.json. The result is /etc/ark-bios/settings, which `ark-bios apply`
# writes to the flash.
{ config, lib, pkgs, ... }:
let
  inherit (lib) mkOption types;
  ark-bios = pkgs.callPackage ./package.nix { };
  cfg = config.ark1550.bios;

  versionsDir = ./bios/versions;
  versions = builtins.attrNames (lib.filterAttrs (_: t: t == "directory") (builtins.readDir versionsDir));
  # Options (types, docs) come from the first listed version; the others must have the same
  # layout for every option that is set (assertion below).
  optionsOf = v: lib.importJSON (versionsDir + "/${v}/options.json");
  dir = versionsDir + "/${builtins.head cfg.versions}";
  options = optionsOf (builtins.head cfg.versions);
  manual = if builtins.pathExists (dir + "/manual.json") then lib.importJSON (dir + "/manual.json") else { options = [ ]; };
  layout = v: lib.listToAttrs (map (q: lib.nameValuePair q.key
    { inherit (q) kind var off size opts min max; }) (optionsOf v));
  setKeys = builtins.attrNames (lib.filterAttrs (_: v: v != null) cfg.settings);
  layoutMismatch = lib.concatMap (v: let l0 = layout (builtins.head cfg.versions); l = layout v; in
    map (k: "${v}: ${k}") (builtins.filter (k: l.${k} or null != l0.${k}) setKeys)) (builtins.tail cfg.versions);

  # Manual description: by (menu, prompt), else by prompt if it occurs only once in manual.json.
  byMenuPrompt = lib.listToAttrs (map (e: lib.nameValuePair "${e.menu}\n${e.prompt}" e) manual.options);
  byPrompt = lib.mapAttrs (_: builtins.head)
    (lib.filterAttrs (_: es: builtins.length es == 1) (lib.groupBy (e: e.prompt) manual.options));
  manualFor = q: byMenuPrompt."${q.menu}\n${q.prompt}" or byPrompt.${q.prompt} or null;

  # OneOf without values (Boot Option #%d, System Language...) is filled by the BIOS at runtime, cannot be set.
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
    if v == null then "not given"
    else if q.kind == "CheckBox" then lib.boolToString (v != 0)
    else if q.kind == "OneOf" && byLabel q && q.opts ? ${toString v} then ''`"${q.opts.${toString v}}"`''
    else "`${toString v}`";
  loc = q: "${q.var}+0x${lib.fixedWidthString 3 "0" (lib.toHexString q.off)}";
  md = lib.escape [ "\\" "`" "*" "_" "<" ">" "[" "]" ];

  describe = q:
    let m = manualFor q; in
    lib.concatStringsSep "\n\n" (lib.filter (s: s != "") [
      "**${md q.prompt}** (menu ${if q.menu == "" then "without title" else md q.menu}), `${loc q}`, ${toString q.size} B."
      (lib.optionalString (m != null)
        (m.description + lib.optionalString (m.page or null != null) " (manual p. ${toString m.page})"))
      (lib.optionalString (q.help != "") "BIOS help: ${md q.help}")
      "Factory value: ${show q q.default}."
      (lib.optionalString (q.kind == "OneOf") ("Values:\n" + lib.concatMapStrings (x:
        "\n- ${if byLabel q then ''`"${x.label}"`'' else "`${toString x.value}` (${md x.label})"} = ${toString x.value}"
        + lib.optionalString (m != null && m.values ? ${x.label}) ": ${m.values.${x.label}}") (values q)))
    ]);

  # Writes for biosset.py, in setup order; note goes into the file as a comment.
  entries = lib.optional cfg.clearPassword { line = "Password=clear"; note = "administrator and user password removed"; }
    ++ lib.concatMap (q: let v = cfg.settings.${q.key}; i = toInt q v; in
      lib.optional (v != null) {
        line = "${loc q}=${toString i}";
        note = "${lib.optionalString (q.menu != "") "${q.menu} / "}${q.prompt} = ${if q.kind == "CheckBox" then lib.boolToString v else q.opts.${toString i} or (toString i)}";
      }) qs;
in
{
  options.ark1550.bios = {
    enable = lib.mkEnableOption "ark-bios and /etc/ark-bios/settings (backup and setting of the ARK-1550 BIOS)";

    versions = mkOption {
      type = types.nonEmptyListOf (types.enum versions);
      default = versions;
      description = ''
        Firmware versions (directories in bios/versions) the settings are written on.
        Option types and docs come from the first one; every other listed version must
        have the same layout (variable, offset, values) for each option that is set,
        otherwise evaluation fails. `ark-bios` writes nothing on firmware not listed.
      '';
    };

    clearPassword = mkOption {
      type = types.bool;
      default = false;
      description = "Remove the administrator and user password (variable AMITSESetup).";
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
        BIOS setup options. The key is the slug of the prompt, on collision extended
        by the menu, or by the offset. `null` = leave the value in the BIOS unchanged.
      '';
    };

    lines = mkOption {
      type = types.listOf types.str;
      readOnly = true;
      description = "Resulting writes for biosset.py (`Setup+0x19E=1`, `Password=clear`).";
    };

    applyOnBoot = mkOption {
      type = types.bool;
      default = false;
      description = ''
        Run `ark-bios apply -y` once at boot and print the result to the system
        console (`console=ttyS0` → COM1). Only on boards reporting SMBIOS board_name
        SHARKBAY (MIO-5271); `ark-bios` itself still refuses unknown firmware.
        Meant for the ISO: boot the stick, read "ARK-BIOS: OK" on the serial console.
      '';
    };
  };

  config = {
    ark1550.bios.lines = map (e: e.line) entries;
    assertions = [{
      assertion = layoutMismatch == [ ];
      message = "ark1550.bios: options with a different layout than in ${builtins.head cfg.versions}: "
        + lib.concatStringsSep ", " layoutMismatch + " (restrict ark1550.bios.versions)";
    }];
    environment = lib.mkIf cfg.enable {
      systemPackages = [ ark-bios ];
      etc."ark-bios/settings".text = ''
        # Generated by the NixOS module ark1550.bios, read by `ark-bios apply`.
        Version=${lib.concatStringsSep "," cfg.versions}
      '' + lib.concatMapStrings (e: "${e.line}  # ${e.note}\n") entries;
    };

    systemd.services.ark-bios-apply = lib.mkIf (cfg.enable && cfg.applyOnBoot) {
      description = "Write the ARK-1550 BIOS settings (ark-bios apply)";
      wantedBy = [ "multi-user.target" ];
      after = [ "systemd-modules-load.service" ];
      unitConfig.ConditionFirmware = ''smbios-field(board_name = "SHARKBAY")'';
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        StandardOutput = "journal+console";
        StandardError = "journal+console";
      };
      script = ''
        # Read before NTP/the kernel can correct it: a lost CMOS starts the clock at 2013,
        # and the BIOS then also reloads factory settings (typically a dead CMOS battery).
        rtc=$(cat /sys/class/rtc/rtc0/since_epoch 2>/dev/null || true)
        cmos() {
          if [ -n "$rtc" ] && [ "$rtc" -lt 1577836800 ]; then
            echo "ARK-BIOS: WARNING CMOS/RTC reset (clock $(date -u -d @"$rtc" +%F)), BIOS lost its settings - check the CMOS battery"
          fi
        }
        echo "ARK-BIOS: ark-bios apply -y ..."
        if ${ark-bios}/bin/ark-bios apply -y; then
          echo "ARK-BIOS: OK (details above; new values take effect after a reboot)"
          cmos
        else
          echo "ARK-BIOS: FAILED (journalctl -u ark-bios-apply)"
          cmos
          exit 1
        fi
      '';
    };
  };
}
