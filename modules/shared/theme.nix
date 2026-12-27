# Stylix settings shared by NixOS and Home Manager
pkgs:
let font = { package = pkgs.nerd-fonts.caskaydia-mono; name = "CaskaydiaMono Nerd Font"; };
in {
  enable = true;
  base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
  fonts = {
    monospace = font;
    sansSerif = font;
    serif = font;
    sizes = { terminal = 11; applications = 12; popups = 10; desktop = 10; };
  };
}
