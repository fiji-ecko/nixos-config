{ config, pkgs, ... }:
let
  c = config.theme.colors;
in
{
  programs.kitty = {
    enable = true;

    font = {
      name = config.theme.fonts.mono;
      size = 16;
    };

    settings = {
      # Base
      background = c.base;
      foreground = c.text;
      cursor = c.text;
      cursor_text_color = c.base;

      selection_background = c.surface;
      selection_foreground = c.text;

      # ANSI normal
      color0 = c.black;
      color1 = c.red;
      color2 = c.green;
      color3 = c.yellow;
      color4 = c.blue;
      color5 = c.purple;
      color6 = c.cyan;
      color7 = c.text;

      # ANSI bright
      color8 = c.overlay;
      color9 = c.redBright;
      color10 = c.greenBright;
      color11 = c.yellowBright;
      color12 = c.blueBright;
      color13 = c.purpleBright;
      color14 = c.cyanBright;
      color15 = c.white;

      background_opacity = "1.0";
      confirm_os_window_close = 0;
      shell_integration = "enabled";

      shell = "${pkgs.fish}/bin/fish";
    };
  };
}
