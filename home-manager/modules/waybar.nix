{ config, lib, ... }:
let
  colors = config.theme.colors;
  colorDefs = {
    "bg" = colors.mantle;
    "bg-buttom" = colors.base;
    "bg-active-buttom" = colors.text;
    "fg" = colors.text;
    "accent" = colors.accent;
    "clr-lang" = colors.blue;
    "clr-memory" = colors.cyan;
    "clr-network" = colors.green;
    "clr-volume" = colors.yellow;
    "clr-battery" = colors.orange;
    "clr-power" = colors.red;
    "clr-clock" = colors.purple;
    "clr-charging" = colors.greenBright;
    "crust" = colors.crust;
  };
  colorsCss = lib.concatStringsSep "\n" (
    lib.mapAttrsToList (name: value: "@define-color ${name} ${value};") colorDefs
  ) + "\n";
in
{
  programs.waybar.enable = true;

  xdg.configFile = {
    "waybar/config.jsonc" = {
      source = ./files/waybar/config.jsonc;
      force = true;
    };
    "waybar/style.css" = {
      source = ./files/waybar/style.css;
      force = true;
    };
    "waybar/colors.css" = {
      text = colorsCss;
      force = true;
    };
    "waybar/scripts/keyboard-layout.sh" = {
      source = ./files/waybar/scripts/keyboard-layout.sh;
      executable = true;
      force = true;
    };
  };
}
