{ pkgs, ... }:
{
  stylix = {
    enable = true;
    polarity = "either";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";

    image = ../wallpapers/flower.png;

    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
    };

    opacity = {
      applications = 1.0;
      terminal = 0.95; # 0.95
      desktop = 1.0;
      popups = 1.0;
    };

    icons = {
      enable = true;
      package = pkgs.gruvbox-plus-icons;
      light = "Gruvbox-Plus-Light";
      dark = "Gruvbox-Plus-Dark";
    };


# if you're changing a nerd font and some nerd font icons are not showing,
# run this: fc-cache -r.
    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.caskaydia-mono;
        name = "CaskaydiaMono Nerd Font";
      };

      sansSerif = {
        package = pkgs.nerd-fonts.caskaydia-mono;
        name = "CaskaydiaMono Nerd Font";
      };

      serif = {
        package = pkgs.nerd-fonts.caskaydia-mono;
        name = "CaskaydiaMono Nerd Font";
      };
    };

    fonts.sizes = {
      terminal = 11;
      applications = 12;
      popups = 10;
      desktop = 10;
    };

    targets = {
      nixos-icons.enable = true;
      fzf.enable = true;
      gtk.enable = true;
      hyprland.enable = true;
      hyprlock.enable = false;
      yazi.enable = true;
      kitty.enable = true;
      mpv.enable = true;
      neovim.enable = true;
      qt.enable = true;
      tmux.enable = true;
      spotify-player.enable = true;
      btop.enable = true;
      vim.enable = true;
      waybar.enable = true;
      # wofi.enable = true;
      librewolf.profileNames = [ "default" ];
      zathura.enable = true;
    };
  };
}


# {
#   "base00": "#282828",
#   "base01": "#3c3836",
#   "base02": "#504945",
#   "base03": "#665c54",
#   "base04": "#bdae93",
#   "base05": "#d5c4a1",
#   "base06": "#ebdbb2",
#   "base07": "#fbf1c7",
#   "base08": "#fb4934",
#   "base09": "#fe8019",
#   "base0A": "#fabd2f",
#   "base0B": "#b8bb26",
#   "base0C": "#8ec07c",
#   "base0D": "#83a598",
#   "base0E": "#d3869b",
#   "base0F": "#d65d0e",
#   "author": "Dawid Kurek (dawikur@gmail.com), morhetz (https://github.com/morhetz/gruvbox)",
#   "scheme": "Gruvbox dark, medium",
#   "slug": "gruvbox-dark-medium"
# }
