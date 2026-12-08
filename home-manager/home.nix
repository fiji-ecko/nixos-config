{ config, pkgs, inputs, ... }: {
	imports = [
		inputs.nixvim.homeModules.nixvim
		inputs.stylix.homeModules.stylix
		inputs.helium-flake.homeModules.default
		./home-packages.nix
		./modules/default.nix
	];
}
