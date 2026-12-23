{ config, ... }:
let
  c = config.theme.colors;
in
{
  # Layout follows TheMaxMur/NixOS-Configuration (home/modules/fastfetch),
  # recoloured with the active gruvbox palette. Run manually: `fastfetch`.
  programs.fastfetch = {
    enable = true;

    settings = {
      logo = {
        type = "builtin";
        source = "NixOS";
        padding = {
          top = 1;
          left = 2;
          right = 3;
        };
        color = {
          "1" = c.blue;
          "2" = c.blueBright;
          "3" = c.cyan;
          "4" = c.blueBright; # snowflake itself
          "5" = c.blue;
          "6" = c.cyan;
          "7" = c.cyanBright;
          "8" = c.blueBright;
          "9" = c.blue;
        };
      };

      display.color = {
        keys = c.blueBright;
        title = c.blueBright;
        output = c.text;
        separator = c.overlay;
      };

      modules = [
        "title"
        "separator"
        {
          type = "os";
          key = "Distro";
          format = "{3}";
        }
        {
          type = "kernel";
          key = "Kernel Version";
          format = "{2}";
        }
        {
          type = "packages";
          format = "{9}";
        }
        "shell"
        "wm"
        "separator"
        {
          type = "cpu";
          format = "{1} - {3} Cores";
        }
        {
          # The reference config hides integrated GPUs; this laptop only has
          # one, so it would print "No GPUs found".
          type = "gpu";
          key = "GPU";
          format = "{2}";
        }
        { type = "memory"; }
        { type = "disk"; }
      ];
    };
  };
}
