{
  description = "My system configuration";

  inputs = {

    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

    # Solo per Waybar >= 0.16.0 (click sui workspace con config Lua)
    nixpkgs-waybar.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    stylix = {
      url = "github:nix-community/stylix/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs = { nixpkgs, home-manager, stylix, ... }@inputs:
  let
    system = "x86_64-linux";
    stateVersion = "26.05"; # do not bump on upgrades
    user = "sezium";
    apps = import ./modules/shared/apps.nix;
    hosts = [ "laptop" "desktop" ];

    # every .nix file in a folder, so no default.nix is needed
    nixFiles = dir: nixpkgs.lib.filter (nixpkgs.lib.hasSuffix ".nix") (nixpkgs.lib.filesystem.listFilesRecursive dir);

    perHost = f: nixpkgs.lib.listToAttrs (map f hosts);
  in {
    nixosConfigurations = perHost (host: {
      name = host;
      value = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs user apps; };
        modules = nixFiles ./modules/nixos ++ [
          ./hosts/${host}/configuration.nix
          stylix.nixosModules.stylix
          { networking.hostName = host; system.stateVersion = stateVersion; }
        ];
      };
    });

    homeConfigurations = perHost (host: {
      name = "${user}@${host}";
      value = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        extraSpecialArgs = { inherit inputs user apps stateVersion; };
        modules = nixFiles ./modules/home ++ [
          ./hosts/${host}/home.nix
          stylix.homeModules.stylix
        ];
      };
    });
  };
}
