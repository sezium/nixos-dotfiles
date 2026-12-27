# Common to every host: users, login, network, Nix
{ pkgs, user, ... }:
{
  time.timeZone = "Europe/Rome";
  nixpkgs.config = { allowUnfree = true; allowBroken = true; };
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  programs.nh = {
    enable = true;
    flake = "/home/${user}/.config/nixos-dotfiles";
    clean = { enable = true; extraArgs = "--keep-since 4d --keep 3"; };
  };

  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  users.users.${user} = { isNormalUser = true; extraGroups = [ "wheel" "networkmanager" "audio" ]; };
  # no password at login: hyprlock is started right away by Hyprland
  services.greetd = { enable = true; settings.default_session = { command = "start-hyprland"; inherit user; }; };

  networking.networkmanager.enable = true;
  networking.firewall = { allowedTCPPorts = [ 53317 ]; allowedUDPPorts = [ 53317 ]; }; # LocalSend
  services.openssh = {
    enable = true;
    settings = { PasswordAuthentication = true; UseDns = true; X11Forwarding = true; };
  };

  programs.nix-ld.enable = true; # run non-Nix binaries
  services.envfs.enable = true;  # provides /bin/bash and friends
  environment.localBinInPath = true;
  environment.systemPackages = with pkgs; [ home-manager man-pages man-pages-posix networkmanagerapplet xdg-utils ];
}
