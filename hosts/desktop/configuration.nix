# Desktop: i5-4460, GT 1030
{ pkgs, ... }:
{
  imports = [ ./hardware-configuration.nix ../../modules/hardware/nvidia/nixos.nix ];

  # --- boot and services ---
  boot.loader.grub = { enable = true; device = "/dev/sda"; configurationLimit = 5; }; # BIOS boot

  services.flatpak.enable = true;
  services.avahi = { enable = true; nssmdns4 = true; }; # find the printer on the LAN
  services.printing = { enable = true; drivers = [ pkgs.cups-brother-hl1210w ]; }; # also drives the 1212W
  hardware.printers = {
    ensureDefaultPrinter = "HL-1212W";
    ensurePrinters = [{
      name = "HL-1212W";
      location = "Home";
      deviceUri = "ipp://192.168.1.105/ipp";
      model = "brother-HL1210W-cups-en.ppd";
      ppdOptions.PageSize = "A4";
    }];
  };

  # packages only for this host
  environment.systemPackages = with pkgs; [ ];
}
