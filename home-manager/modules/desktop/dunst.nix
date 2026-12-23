{ config, pkgs, ... }:
let
  colors = config.theme.colors;
  names = builtins.attrNames colors;
  placeholders = [ "@mono@" ] ++ map (name: "@${name}@") names;
  values = [ config.theme.fonts.mono ] ++ map (name: builtins.getAttr name colors) names;
  dunstrc = builtins.replaceStrings placeholders values
    (builtins.readFile ../files/dunst/dunstrc);
in
{
  xdg.configFile."dunst/dunstrc" = {
    text = dunstrc;
    force = true;
  };

  home.packages = [ pkgs.dunst ];
}
