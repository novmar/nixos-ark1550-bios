# NixOS ISO s ark-bios a standardnim nastavenim BIOSu flotily.
{ lib, pkgs, modulesPath, ... }:
let
  # Pristup do ISO (SSH klice, heslo roota) z local.nix, ktery NENI v gitu.
  # Flake ho uvidi jen pri sestaveni pres path: (scripts/build-iso.sh).
  local =
    if builtins.pathExists ./local.nix then import ./local.nix
    else { rootAuthorizedKeys = [ ]; rootPassword = null; };
in
{
  imports = [ "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix" ];

  # Standardni nastaveni flotily. Poradi bootu se nemeni - zalezi na disku kusu.
  ark1550.bios = {
    enable = true;
    clearPassword = true;
    settings = {
      restore-ac-power-loss = "Power On";
      lan1-pxe-rom = "Enabled";
      lan2-pxe-rom = "Enabled";
      wake-on-lan = "Enabled";
      pcie-wake-from-s5 = "Enabled";
      # Bez Hot Plug BIOS vypne cely SATA radic, kdyz pri startu na portu nenajde disk.
      hot-plug-0x1e1 = "Enabled"; # port 0, 2.5" sachta
      hot-plug-0x1e2 = "Enabled";
      hot-plug-0x1e3 = "Enabled";
      hot-plug-0x1e4 = "Enabled";
      boot-option-filter = "UEFI and Legacy";
      console-redirection-0x47a = true; # COM0 v setupu = fyzicky COM1
      terminal-type-com0 = "VT-UTF8";
      setup-prompt-timeout = 3;
      ec-watch-dog-function = "Disable";
      watchdog = "Disabled"; # AMT
      wake-system-with-fixed-time = "Disabled";
    };
  };

  image.baseName = lib.mkForce "ark-bios-nixos";
  isoImage.volumeID = "ARKBIOS";

  environment.systemPackages = with pkgs; [ flashrom python3 dmidecode pciutils smartmontools ethtool efibootmgr ];

  # lpc_ich/iTCO_wdt drzi oblast, pres kterou flashrom cte SPI flash.
  boot.blacklistedKernelModules = [ "lpc_ich" "iTCO_wdt" ];
  # Konzole i na COM1 (BIOS ma po ark-bios Console Redirection 115200).
  boot.kernelParams = [ "console=tty0" "console=ttyS0,115200" ];

  users.users.root.openssh.authorizedKeys.keys = local.rootAuthorizedKeys;
  services.openssh.settings.PermitRootLogin =
    lib.mkForce (if local.rootPassword != null then "yes" else "prohibit-password");
  users.users.root.initialPassword = lib.mkIf (local.rootPassword != null) (lib.mkForce local.rootPassword);
  users.users.root.initialHashedPassword = lib.mkIf (local.rootPassword != null) (lib.mkForce null);

  services.getty.helpLine = lib.mkForce ''

        ARK-1550 BIOS:  ark-bios stav      co by se zmenilo (nic nezapise)
                        ark-bios obnov     zapise /etc/ark-bios/nastaveni + smaze heslo
        Zalohy: /root/ark-bios (a na Ventoy flashce ark-bios/, kdyz z ni bootuje)
  '';
}
