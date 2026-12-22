{
  services.fwupd.enable = true;   # aggiornamenti BIOS/firmware Lenovo
  services.thermald.enable = true;
  services.fstrim.enable = true;
  services.upower.enable = true;

  services.tlp = {
    enable = true;
    settings = {
      # soglie di carica per allungare la vita delle due batterie
      START_CHARGE_THRESH_BAT0 = 75;
      STOP_CHARGE_THRESH_BAT0 = 80;
      START_CHARGE_THRESH_BAT1 = 75;
      STOP_CHARGE_THRESH_BAT1 = 80;
    };
  };
}
