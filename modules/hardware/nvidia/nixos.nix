# Pascal cards (GT 1030): 580 is the last driver, proprietary modules only
{ config, pkgs, ... }:
{
  boot.kernelPackages = pkgs.linuxPackages_6_12; # newer kernels may break the legacy driver
  nixpkgs.config.nvidia.acceptLicense = true;
  hardware.graphics = { enable = true; enable32Bit = true; };
  services.xserver = { enable = true; videoDrivers = [ "nvidia" ]; excludePackages = [ pkgs.xterm ]; };
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true; # no corruption after suspend
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
  };
}
