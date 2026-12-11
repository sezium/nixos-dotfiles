{ pkgs, stateVersion, hostname, ... }: {

  imports = [
    ./hardware-configuration.nix
    ./boot
    ./kernel
    ./drivers
    ./services
    ./packages
    ../../modules
  ];

  drivers.intel.enable = true;

  networking.hostName = hostname;
  system.stateVersion = stateVersion;

}

