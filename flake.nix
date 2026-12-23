{
  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";

    # Only used for `awww`, which is not packaged in nixos-25.11 yet.
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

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
      pkgs = nixpkgs.legacyPackages.${system};

      baseSettings = import ./settings.nix { inherit pkgs; };

      mkSettings = mode: baseSettings // {
        theme = baseSettings.theme // { inherit mode; };
      };

      mkHost = { themeMode }:
        let settings = mkSettings themeMode; in
        nixpkgs.lib.nixosSystem {
          inherit system;

          specialArgs = {
            inherit inputs homeStateVersion settings;
          };

          modules = [
            happ-nixos.nixosModules.default
            ./hosts/${settings.hostname}
          ];
        };
    in
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-rfc-style;

      nixosConfigurations = {
        nixos = mkHost { themeMode = "dark"; };
        nixos-light = mkHost { themeMode = "light"; };
      };
    };
}
