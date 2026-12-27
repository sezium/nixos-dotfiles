{ pkgs, ... }:
{
  # user packages only for this host
  home.packages = with pkgs; [ ];

  myHyprland = {
    monitors = [
      { output = "eDP-1"; mode = "preferred"; position = "auto"; scale = 1.0; }
      { output = "HDMI-A-2"; mode = "1920x1080@60"; position = "auto"; scale = 2.0; mirror = "eDP-1"; }
    ];
    extraLua = ''
      hl.device({ name = "synaptics-tm3276-022", sensitivity = 0.64 })
      hl.device({ name = "tpps/2-ibm-trackpoint", sensitivity = 0.64 })
    '';
  };
}
