{ apps, lib, ... }:
let
  # voci secondarie di Thunar che confondono la ricerca
  hidden = [ "thunar-bulk-rename" "thunar-settings" "thunar-volman-settings" ];
in
{
  home.file.".config/wofi/config".text =
    builtins.readFile ./wofi/wofi-menu/config + "\nterm=${apps.env.TERMINAL}\n";
  home.file.".config/wofi/style.css".source = ./wofi/wofi-menu/style.css;

  xdg.dataFile = lib.listToAttrs (map (n: {
    name = "applications/${n}.desktop";
    value.text = ''
      [Desktop Entry]
      Type=Application
      Name=${n}
      NoDisplay=true
    '';
  }) hidden);
}
