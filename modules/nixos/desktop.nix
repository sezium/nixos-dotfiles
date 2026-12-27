# Common to every host: Hyprland session, sound, Bluetooth, theme, default apps
{ pkgs, lib, apps, ... }:
{
  programs.hyprland.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = [ "hyprland" "gtk" ];
  };

  security.rtkit.enable = true; # low-latency audio
  services.pipewire = { enable = true; pulse.enable = true; alsa = { enable = true; support32Bit = true; }; };

  services.blueman.enable = true;
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = { Experimental = true; FastConnectable = true; }; # Experimental = device battery level
      Policy.AutoEnable = true;
    };
  };

  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.gnome.gnome-keyring.enable = true; # keeps browser accounts saved

  stylix = import ../shared/theme.nix pkgs;

  environment.sessionVariables = apps.env // { CHROME_EXECUTABLE = apps.env.BROWSER; }; # used by Flutter
  # open each file type with the app chosen in apps.nix
  xdg.mime.defaultApplications =
    let assoc = app: types: lib.genAttrs types (_: app); in
    assoc apps.desktop.browser [ "text/html" "x-scheme-handler/http" "x-scheme-handler/https" "x-scheme-handler/about" "x-scheme-handler/unknown" ]
    // assoc apps.desktop.fileManager [ "inode/directory" ]
    // assoc apps.desktop.image [ "image/png" "image/jpeg" "image/gif" "image/svg+xml" ]
    // assoc apps.desktop.media [ "video/mp4" "video/x-matroska" "audio/mpeg" "audio/ogg" ]
    // assoc apps.desktop.pdf [ "application/pdf" ];
}
