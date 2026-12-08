{ lib, pkgs, ... }:
{
  options.theme.colors = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = {
      base = "#1e1e2e";
      mantle = "#181825";
      crust = "#131822";
      surface = "#313244";
      black = "#45475a";
      overlay = "#6c7086";
      text = "#cdd6f4";
      white = "#ffffff";
      accent = "#ff336c";

      red = "#fb7185";
      redBright = "#ff336c";
      orange = "#fb923c";
      yellow = "#fbbf24";
      yellowBright = "#ffffa5";
      green = "#34d399";
      greenBright = "#4ade80";
      cyan = "#22d3ee";
      cyanBright = "#67e8f9";
      blue = "#818cf8";
      blueBright = "#a5b4fc";
      purple = "#a78bfa";
      purpleBright = "#c4b5fd";
    };
    description = "Shared color palette used by Home Manager modules.";
  };

  config = {
    gtk = {
      enable = true;
      theme = {
        name = "catppuccin-mocha-pink-standard";
        package = pkgs.catppuccin-gtk.override {
          variant = "mocha";
          accents = [ "pink" ];
        };
      };
      iconTheme = {
        name = "Papirus-Dark";
        package = pkgs.catppuccin-papirus-folders.override {
          flavor = "mocha";
          accent = "pink";
        };
      };
      cursorTheme = {
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
        size = 24;
      };
      colorScheme = "dark";
    };

    qt = {
      enable = true;
      platformTheme.name = "gtk3";
      style.name = "kvantum";
    };

    home.packages = [
      (pkgs.catppuccin-kvantum.override {
        variant = "mocha";
        accent = "pink";
      })
    ];

    xdg.configFile."Kvantum/kvantum.kvconfig".text = ''
      [General]
      theme=catppuccin-mocha-pink
    '';

    dconf.settings."org/gnome/desktop/interface".accent-color = "pink";

    home.sessionVariables.GTK_THEME = "catppuccin-mocha-pink-standard";
  };
}
