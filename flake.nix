{
	description = "My system configuration";

	inputs = {
  	nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";

		home-manager = {
		  url = "github:nix-community/home-manager/release-25.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};

    happ-nixos.url = "git+https://codeberg.org/VOXEL0798/happ.flake.git";

    nixvim = {
      url = "github:nix-community/nixvim/nixos-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    opencode.url = "github:anomalyco/opencode";

    artcraft.url = "github:ipeglin/artcraft-nix";

    helium-flake.url = "github:oxcl/nix-flake-helium-browser";
    helium-flake.inputs.nixpkgs.follows = "nixpkgs";
	};

	outputs = { nixpkgs, home-manager, happ-nixos, helium-flake, ... }@inputs:
		let
			system = "x86_64-linux";
			homeStateVersion = "25.11";
			user = "fiji-ecko";
		in {
			nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
				inherit system;
				
				specialArgs = {
					inherit inputs user homeStateVersion;
					hostname = "nixos";
				};
				modules = [ 
          happ-nixos.nixosModules.default
          ./configuration.nix 
        ]; 
			};

			homeConfigurations.fiji-ecko = 
				home-manager.lib.homeManagerConfiguration {
					pkgs = nixpkgs.legacyPackages.${system};
					modules = [ ./home-manager/home.nix ];   
          extraSpecialArgs = { inherit inputs; };
				};
		};
}
