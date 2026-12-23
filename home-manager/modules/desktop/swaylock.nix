{ config, pkgs, lib, ... }:
let
  c = config.theme.colors;
  hex = s: lib.removePrefix "#" s;
in
{
  programs.swaylock = {
    enable = true;
    # Clock: time uses font-size (200), date is 40% of it (80). The patch also
    # keeps status/layout text at 32% (64) and stacks the date below the time.
    package = pkgs.swaylock-effects.overrideAttrs (old: {
      patches = (old.patches or []) ++ [ ../files/swaylock/clock-text.patch ];
    });
    settings = {
      screenshots = true;
      "effect-blur" = "10x10";
      "effect-vignette" = "0.5:0.5";

      indicator = true;
      "indicator-radius" = 200;
      "indicator-thickness" = 10;
      "indicator-idle-visible" = true;

      "text-color" = hex c.text;
      "text-clear-color" = hex c.text;
      "text-ver-color" = hex c.text;
      "text-wrong-color" = hex c.base;
      "font-size" = 200;
      font = "${config.theme.fonts.mono} Bold";

      clock = true;
      timestr = "%H:%M";
      datestr = "%d-%m-%Y";

      "key-hl-color" = hex c.green;
      "bs-hl-color" = hex c.red;

      "ring-color" = hex c.blue;
      "ring-ver-color" = hex c.green;
      "ring-wrong-color" = hex c.red;
      "ring-clear-color" = hex c.yellow;

      "inside-color" = hex c.base + "ff";
      "inside-ver-color" = hex c.base + "ff";
      "inside-wrong-color" = hex c.base + "ff";
      "inside-clear-color" = hex c.base + "ff";

      "line-color" = hex c.base + "00";
      "separator-color" = hex c.base + "00";

      "layout-bg-color" = hex c.base + "ff";
      "layout-border-color" = hex c.blue;
      "layout-text-color" = hex c.text;
    };
  };
}
