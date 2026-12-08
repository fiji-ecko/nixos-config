{ config, pkgs, inputs, ... }: {
	imports = [
		inputs.nixvim.homeModules.nixvim
		inputs.stylix.homeManagerModules.stylix
		inputs.helium-flake.homeModules.default
		./home-packages.nix
		./modules/default.nix
	];
}
