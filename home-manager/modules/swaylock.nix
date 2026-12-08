{ pkgs, ... }:
{
  programs.swaylock = {
    enable = true;
    # Clock: time uses font-size (200), date is 40% of it (80). The patch also
    # keeps status/layout text at 32% (64) and stacks the date below the time.
    package = pkgs.swaylock-effects.overrideAttrs (old: {
      patches = (old.patches or []) ++ [ ./files/swaylock/clock-text.patch ];
    });
    settings = {
      screenshots = true;
      "effect-blur" = "10x10";
      "effect-vignette" = "0.5:0.5";

      indicator = true;
      "indicator-radius" = 200;
      "indicator-thickness" = 10;
      "indicator-idle-visible" = true;

      "text-clear-color" = "cdd6f4";
      "text-ver-color" = "ffffff";
      "text-wrong-color" = "ffffff";
      "font-size" = 200;
      font = "IBM Plex Mono Bold";

      clock = true;
      timestr = "%H:%M";
      datestr = "%d-%m-%Y";

      "text-color" = "cdd6f4";
      "key-hl-color" = "00c853";
      "bs-hl-color" = "ff1744";

      "ring-color" = "0a84ff";
      "ring-ver-color" = "00c853";
      "ring-wrong-color" = "ff1744";
      "ring-clear-color" = "ffc400";

      "inside-color" = "1e1e2eff";
      "inside-ver-color" = "1e1e2eff";
      "inside-wrong-color" = "1e1e2eff";
      "inside-clear-color" = "1e1e2eff";

      "line-color" = "1e1e2e00";
      "separator-color" = "1e1e2e00";

      "layout-bg-color" = "1e1e2eff";
      "layout-border-color" = "0a84ff";
      "layout-text-color" = "cdd6f4";
    };
  };
}
