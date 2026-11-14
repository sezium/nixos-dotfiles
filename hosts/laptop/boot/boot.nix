{
  boot = {
    bootspec.enable = true;
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      systemd-boot.configurationLimit = 5; 
      # timeout = 0; # you are still able to open menu with space + esc
      # systemd-boot.editor = false;
    };
    # kernelParams = [
    #   "quiet"
    #   "splash"
    #   "vga=current"
    #   "rd.systemd.show_status=false"
    #   "rd.udev.log_level=3"
    #   "udev.log_priority=3"
    # ];
    # consoleLogLevel = 0;
    # initrd.verbose = false;

  };
   


}
