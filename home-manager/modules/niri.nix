{ config, pkgs, ... }:
let
  dir = ./files/niri;
  files = builtins.attrNames (builtins.readDir dir);
in
{
  xdg.configFile = builtins.listToAttrs (map (f: {
    name = "niri/${f}";
    value = {
      source = dir + "/${f}";
      force = true;
    };
  }) files);
}
