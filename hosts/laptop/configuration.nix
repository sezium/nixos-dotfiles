# Laptop: ThinkPad T480
{ pkgs, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  # --- boot ---
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.bootspec.enable = true;
  boot.loader = { # UEFI
    systemd-boot = { enable = true; configurationLimit = 5; };
    efi.canTouchEfiVariables = true;
  };

  # --- Intel graphics and power ---
  hardware.graphics = { enable = true; enable32Bit = true; extraPackages = [ pkgs.intel-media-driver ]; };
  services.fwupd.enable = true; # BIOS updates
  services.thermald.enable = true;
  services.fstrim.enable = true;
  services.upower.enable = true;
  services.tlp.enable = true;
  # charge between 75% and 80% on both batteries, to make them last longer
  services.tlp.settings = {
    START_CHARGE_THRESH_BAT0 = 75;
    STOP_CHARGE_THRESH_BAT0 = 80;
    START_CHARGE_THRESH_BAT1 = 75;
    STOP_CHARGE_THRESH_BAT1 = 80;
  };

  # packages only for this host
  environment.systemPackages = with pkgs; [
    libva-utils # `vainfo` checks video acceleration
    wineWow64Packages.waylandFull
  ];
}
