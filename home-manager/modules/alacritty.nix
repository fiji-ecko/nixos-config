{ config, ... }:
let
  colors = config.theme.colors;
in
{
  programs.alacritty = {
    enable = true;
    settings = {
      font = {
        size = 18.0;
        normal = {
          family = "IBM Plex Mono";
        };
      };

      colors = {
        primary = {
          background = colors.base;
          foreground = colors.text;
          bright_foreground = colors.white;
        };

        cursor = {
          text = colors.base;
          cursor = colors.text;
        };

        vi_mode_cursor = {
          text = "CellBackground";
          cursor = "CellForeground";
        };

        selection = {
          text = colors.text;
          background = colors.surface;
        };

        normal = {
          black = colors.black;
          red = colors.red;
          green = colors.green;
          yellow = colors.yellow;
          blue = colors.blue;
          magenta = colors.purple;
          cyan = colors.cyan;
          white = colors.text;
        };

        bright = {
          black = colors.overlay;
          red = colors.redBright;
          green = colors.greenBright;
          yellow = colors.yellowBright;
          blue = colors.blueBright;
          magenta = colors.purpleBright;
          cyan = colors.cyanBright;
          white = colors.white;
        };

        search.matches = {
          foreground = colors.base;
          background = colors.green;
        };

        search.focused_match = {
          foreground = colors.base;
          background = colors.orange;
        };

        footer_bar = {
          background = colors.mantle;
          foreground = colors.text;
        };

        hints.start = {
          foreground = colors.base;
          background = colors.yellow;
        };

        hints.end = {
          foreground = colors.yellow;
          background = colors.base;
        };
      };
    };
  };

  xdg.configFile."alacritty/alacritty.toml".force = true;
}
