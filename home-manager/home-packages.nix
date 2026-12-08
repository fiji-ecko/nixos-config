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
		steam
		prismlauncher

		# CLI utils
		yazi
		alsa-utils
		bat
		bottom  # monitoring
		eza
		fd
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
		(pkgs.writeShellScriptBin "rebuild" ''
			set -e
			cd "$HOME/nix"
			exec sudo nixos-rebuild switch --flake . "$@"
		'')
		(pkgs.writeShellScriptBin "theme" ''
			set -e
			mode="''${1:-}"
			cd "$HOME/nix"
			case "$mode" in
				dark) exec sudo nixos-rebuild switch --flake .#nixos ;;
				light) exec sudo nixos-rebuild switch --flake .#nixos-light ;;
				toggle)
					if [ "$(cat /etc/theme-mode 2>/dev/null)" = "dark" ]; then
						exec sudo nixos-rebuild switch --flake .#nixos-light
					else
						exec sudo nixos-rebuild switch --flake .#nixos
					fi
					;;
				*) echo "usage: theme [dark|light|toggle]" >&2; exit 1 ;;
			esac
		'')
		(pkgs.writeShellScriptBin "update" ''
			set -e
			cd "$HOME/nix"
			exec nix flake update opencode
		'')
	];
}
