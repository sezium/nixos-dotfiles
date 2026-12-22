{ pkgs, ... }: {

  environment.systemPackages = with pkgs; [
    home-manager
    xdg-utils
  ];
}
