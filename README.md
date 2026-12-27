# NixOS Config 

![Anteprima del desktop](preview.png)


## Features

- **Multiple Hosts Support**:
- **Gruvbox Theme**:
- **Hyprland + Waybar**: 
- **Home Manager Integration**:
- **Tmux**:
- **Zsh**;
- **Kitty**;
- **Stylix Support**;

## Layout

```
flake.nix
hosts/<name>/        configuration.nix, hardware-configuration.nix, home.nix
modules/shared/      values used by both system and user: apps, theme
modules/nixos/       system modules, loaded on every host
modules/home/        user modules, loaded on every host
modules/hardware/    optional, a host imports what it needs
```

## Installation

```bash
git clone https://github.com/sezium/nixos-dotfiles ~/.config/nixos-dotfiles
cd ~/.config/nixos-dotfiles
```

New machine: copy `hosts/laptop` to `hosts/<name>`, replace its `hardware-configuration.nix`
with `/etc/nixos/hardware-configuration.nix`, adjust it and add `<name>` to `hosts` in `flake.nix`.

```bash
git add -A   # flakes ignore untracked files
sudo nixos-rebuild switch --flake .#<name>
home-manager switch --flake .#sezium@<name>
# afterwards: nh os switch . -H <name>  and  nh home switch . -c sezium@<name>
```
