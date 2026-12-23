{ config, ... }:
let
  c = config.theme.colors;
  # cava expects colours as quoted literals in its config file.
  q = color: "'${color}'";
in
{
  # Run manually (`cava`) in a terminal; it needs audio playing to show bars.
  programs.cava = {
    enable = true;

    settings = {
      general = {
        framerate = 60;
        sensitivity = 100;
        bars = 0;
      };

      input = {
        method = "pulse"; # PipeWire's pulse compatibility layer
        source = "auto";
      };

      smoothing = {
        noise_reduction = 77;
      };

      color = {
        background = q c.base;
        foreground = q c.text;
        gradient = 1;
        gradient_color_1 = q c.greenBright;
        gradient_color_2 = q c.yellow;
        gradient_color_3 = q c.orange;
        gradient_color_4 = q c.red;
      };
    };
  };
}
