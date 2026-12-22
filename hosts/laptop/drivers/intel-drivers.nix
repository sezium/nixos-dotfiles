{ lib, pkgs, config, ... }:
let
  cfg = config.drivers.intel;
in
{
  options.drivers.intel.enable = lib.mkEnableOption "Intel Graphics Drivers";

  config = lib.mkIf cfg.enable {
    # Nessun videoDrivers = [ "intel" ]: il driver "modesetting" e' quello giusto
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = [ pkgs.intel-media-driver ]; # VA-API per UHD 620
    };

    environment.systemPackages = [ pkgs.libva-utils ]; # comando: vainfo
  };
}
