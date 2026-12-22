# NixOS ISO with ark-bios and the fleet's standard BIOS settings.
{ lib, pkgs, modulesPath, ... }:
let
  # Access to the ISO (SSH keys, root password) from local.nix, which is NOT in git.
  # The flake sees it only when built via path: (scripts/build-iso.sh).
  local =
    if builtins.pathExists ./local.nix then import ./local.nix
    else { rootAuthorizedKeys = [ ]; rootPassword = null; };
in
{
  imports = [ "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix" ];

  # Fleet standard. The boot order is not changed - it depends on the unit's disk.
  ark1550.bios = {
    enable = true;
    clearPassword = true;
    # Write the settings right after boot; the result goes to the serial console (COM1).
    applyOnBoot = true;
    settings = {
      restore-ac-power-loss = "Power On";
      lan1-pxe-rom = "Enabled";
      lan2-pxe-rom = "Enabled";
      wake-on-lan = "Enabled";
      pcie-wake-from-s5 = "Enabled";
      # Without Hot Plug the BIOS disables the whole SATA controller when it finds no disk on a port at boot.
      hot-plug-0x1e1 = "Enabled"; # port 0, 2.5" bay
      hot-plug-0x1e2 = "Enabled";
      hot-plug-0x1e3 = "Enabled";
      hot-plug-0x1e4 = "Enabled";
      boot-option-filter = "UEFI and Legacy";
      console-redirection-0x47a = true; # COM0 in setup = physical COM1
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

  # lpc_ich/iTCO_wdt hold the region flashrom reads the SPI flash through.
  boot.blacklistedKernelModules = [ "lpc_ich" "iTCO_wdt" ];
  # Console on COM1 too (after ark-bios the BIOS has Console Redirection at 115200).
  boot.kernelParams = [ "console=tty0" "console=ttyS0,115200" ];

  users.users.root.openssh.authorizedKeys.keys = local.rootAuthorizedKeys;
  services.openssh.settings.PermitRootLogin =
    lib.mkForce (if local.rootPassword != null then "yes" else "prohibit-password");
  users.users.root.initialPassword = lib.mkIf (local.rootPassword != null) (lib.mkForce local.rootPassword);
  users.users.root.initialHashedPassword = lib.mkIf (local.rootPassword != null) (lib.mkForce null);

  services.getty.helpLine = lib.mkForce ''

        ARK-1550 BIOS:  applied automatically at boot (journalctl -u ark-bios-apply)
                        ark-bios status    what would change (writes nothing)
                        ark-bios apply     writes /etc/ark-bios/settings + removes the password
        Backups: /root/ark-bios (and ark-bios/ on a Ventoy stick when booted from one)
  '';
}
