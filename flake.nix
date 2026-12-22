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
    homeStateVersion = "26.05";

    user = "sezium";
    apps = import ./apps.nix;

    hosts = [
      { hostname = "laptop";   stateVersion = "26.05"; }
      { hostname = "desktop";  stateVersion = "26.05"; }
    ];

    makeSystem = { hostname, stateVersion }: nixpkgs.lib.nixosSystem {
      system = system;
      specialArgs = {
        inherit inputs stateVersion hostname user apps;
        # base_dir = ./; # the actual config directory #TODO fix this
      };

      modules = [
        ./hosts/${hostname}/configuration.nix
        stylix.nixosModules.stylix
      ];
    };

  in {
    nixosConfigurations = nixpkgs.lib.foldl' (configs: host:
      configs // {
        "${host.hostname}" = makeSystem {
          inherit (host) hostname stateVersion;
        };
      }) {} hosts;

    homeConfigurations = nixpkgs.lib.listToAttrs (map (host: {
      name = "${user}@${host.hostname}";
      value = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        extraSpecialArgs = {
          inherit inputs homeStateVersion user apps;
        };

        modules = [
          ./home-manager/home.nix
          stylix.homeModules.stylix
          ./home-manager/hosts/${host.hostname}.nix
        ];
      };
    }) hosts);



  };
}
