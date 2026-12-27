{ pkgs, lib, ... }:
{
  stylix = import ../../shared/theme.nix pkgs // {
    polarity = "either";
    image = ../wallpapers/flower.png;
    cursor = { package = pkgs.bibata-cursors; name = "Bibata-Modern-Ice"; size = 24; };
    opacity.terminal = 0.95;
    icons = {
      enable = true;
      package = pkgs.gruvbox-plus-icons;
      light = "Gruvbox-Plus-Light";
      dark = "Gruvbox-Plus-Dark";
    };
    targets = lib.genAttrs
      [ "nixos-icons" "fzf" "gtk" "hyprland" "yazi" "kitty" "mpv" "neovim" "qt" "tmux" "btop" "vim" "waybar" "zathura" ]
      (_: { enable = true; })
      // { hyprlock.enable = false; }; # styled by hand in de/hyprlock.nix
  };
}
