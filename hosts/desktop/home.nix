{ pkgs, ... }:
{
  imports = [ ../../modules/hardware/nvidia/home.nix ];

  # user packages only for this host
  home.packages = with pkgs; [ ];
}
