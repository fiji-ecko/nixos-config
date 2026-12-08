{ pkgs, inputs, ... }:
{
	nixpkgs.config.allowUnfree = true;

	home.packages = with pkgs; [
		# DE / WM
		niri
		waybar
		
		# desktop apps
		imv 
		mpv 
		obs-studio 
		obsidian
		pavucontrol
		teams-for-linux
		telegram-desktop
		fuzzel		
    gparted
    steam
    prismlauncher
        
		# CLI utils
    yazi
		alsa-utils
		bottom  # monitoring
		htop  # monitoring
		brightnessctl
		cliphist  # clipboard list
    wl-clipboard  # clipboard the paste and the copy
		ffmpeg
		ffmpegthumbnailer
		git-graph
		git
		mediainfo
		playerctl
		fastfetch
		silicon  # screenshot a code
		udisks
		ueberzugpp  # просмотр изображений в терминале
		unzip
		w3m
		wget
		zip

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
    (pkgs.writeShellScriptBin "rebuild" ''
      set -e
      cd "$HOME/nix"
      nix flake update opencode
      exec home-manager switch -b backup --flake . "$@"
    '')
    (pkgs.writeShellScriptBin "rebuild-system" ''
      set -e
      cd "$HOME/nix"
      nix flake update opencode
      exec sudo nixos-rebuild switch --flake .
    '')
  ];
}
