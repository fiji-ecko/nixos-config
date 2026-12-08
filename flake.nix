{
  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    happ-nixos.url = "git+https://codeberg.org/VOXEL0798/happ.flake.git";

    nixvim = {
      url = "github:nix-community/nixvim/nixos-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    opencode.url = "github:anomalyco/opencode";

    artcraft.url = "github:ipeglin/artcraft-nix";

    helium-flake = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, happ-nixos, helium-flake, ... }@inputs:
    let
      system = "x86_64-linux";
      homeStateVersion = "25.11";
      user = "fiji-ecko";

      mkTheme = mode: import ./themes { inherit mode; };

      mkHost = { hostname, themeMode }:
        nixpkgs.lib.nixosSystem {
          inherit system;

          specialArgs = {
            inherit inputs user hostname homeStateVersion;
            themeMode = themeMode;
            theme = mkTheme themeMode;
          };

          modules = [
            happ-nixos.nixosModules.default
            ./hosts/${hostname}
          ];
        };
    in
    {
      nixosConfigurations = {
        nixos = mkHost { hostname = "nixos"; themeMode = "dark"; };
        nixos-light = mkHost { hostname = "nixos"; themeMode = "light"; };
      };

      # Standalone Home Manager, kept only as a fallback during the migration.
      homeConfigurations.${user} = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        extraSpecialArgs = {
          inherit inputs user homeStateVersion;
          themeMode = "dark";
          theme = mkTheme "dark";
        };
        modules = [
          ./home-manager/home.nix
          {
            nixpkgs.config.allowUnfree = true;
            home.username = user;
            home.homeDirectory = "/home/${user}";
            home.stateVersion = homeStateVersion;
          }
        ];
      };
    };
}
