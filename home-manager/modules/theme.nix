{ config, lib, pkgs, theme, ... }:
let
  cfg = config.theme;
in
{
  options.theme = {
    mode = lib.mkOption {
      type = lib.types.enum [ "dark" "light" ];
      default = theme.mode;
      description = "Selected theme mode.";
    };
    colors = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = theme.colors;
      description = "Shared color palette used by Home Manager modules.";
    };
  };

  config = {
    stylix = {
      enable = true;
      # We do not use Stylix's patched-package targets, and this avoids a
      # nixpkgs overlay under home-manager's useGlobalPkgs.
      overlays.enable = false;
      polarity = cfg.mode;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/${theme.scheme}.yaml";

      cursor = {
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
        size = 24;
      };

      fonts = {
        monospace = {
          name = "IBM Plex Mono";
          package = pkgs.ibm-plex;
        };
        sansSerif = {
          name = "IBM Plex Sans";
          package = pkgs.ibm-plex;
        };
        serif = {
          name = "IBM Plex Serif";
          package = pkgs.ibm-plex;
        };
        emoji = {
          name = "Noto Color Emoji";
          package = pkgs.noto-fonts-color-emoji;
        };
        sizes = {
          applications = 11;
          terminal = 13;
        };
      };

      iconTheme = {
        enable = true;
        package = pkgs.papirus-icon-theme;
        dark = "Papirus-Dark";
        light = "Papirus-Light";
      };

      targets = {
        # Surfaces with their own hand-written modules: disable Stylix so the
        # two never fight over the same config files.
        gnome.enable = false;
        waybar.enable = false;
        dunst.enable = false;
        vscode.enable = false;
        neovim.enable = false;
        nixvim.enable = false;
        rofi.enable = false;
        kitty.enable = false;
        tmux.enable = false;
        yazi.enable = false;
        zed.enable = false;
        starship.enable = false;
        swaylock.enable = false;
        fuzzel.enable = false;
        alacritty.enable = false;
        foot.enable = false;
        zathura.enable = false;
        fish.enable = false;
        obsidian.enable = false;
        opencode.enable = false;
      };
    };

    gtk.colorScheme = cfg.mode;

    dconf.settings."org/gnome/desktop/interface".accent-color = "orange";
  };
}
