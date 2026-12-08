{ config, pkgs, inputs, ... }: {
	imports = [
		inputs.nixvim.homeModules.nixvim
		inputs.helium-flake.homeModules.default
		./home-packages.nix
		./modules/default.nix
	];
	home = {
		username = "fiji-ecko";
		homeDirectory = "/home/fiji-ecko/";
		stateVersion = "25.11";
	};
}
