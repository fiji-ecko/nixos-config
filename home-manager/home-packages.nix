{ pkgs, inputs, ... }:
{
	home.packages = with pkgs; [
		# desktop apps
		imv
		mpv
		obs-studio
		obsidian
		pavucontrol
		teams-for-linux
		telegram-desktop
		gparted
		prismlauncher

		# CLI utils
		yazi
		(inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.awww)
		alsa-utils
		tty-clock
		bottom  # monitoring
		eza
		fd
		htop  # monitoring
		brightnessctl
		cliphist  # clipboard list
		wl-clipboard  # clipboard the paste and the copy
		wl-mirror
		ffmpeg
		ffmpegthumbnailer
		git-graph
		git
		mediainfo
		playerctl
		ripgrep
		silicon  # screenshot a code
		udisks
		unzip
		w3m
		wget
		zip
		poppler-utils  # PDF previews in yazi

		# HowLinuxWork
		lsscsi

		# Coding stuff
		(python313.withPackages (ps: [ ps.tkinter ]))
		nodejs
		uv

		# other
		bemoji
		nix-prefetch-scripts
		xdg-desktop-portal
		xdg-desktop-portal-gtk
		xwayland-satellite
	] ++ [
		inputs.opencode.packages.${pkgs.stdenv.hostPlatform.system}.default
	];
}
