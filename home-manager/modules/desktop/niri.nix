{ config, settings, ... }:
let
  dir = ../files/niri;
  c = config.theme.colors;
  files = builtins.attrNames (builtins.readDir dir);

  render = name:
    let
      contents = builtins.readFile (dir + "/${name}");
    in
    if name == "config.kdl" then
      builtins.replaceStrings
        [ "@accent@" "@surface@" "@backdrop@" ]
        [ c.accent c.surface c.base ]
        contents
    else if name == "input.kdl" then
      builtins.replaceStrings
        [ "@layouts@" "@options@" ]
        [ settings.keyboard.layouts settings.keyboard.options ]
        contents
    else if name == "output.kdl" then
      builtins.replaceStrings
        [ "@output@" "@mode@" "@scale@" ]
        [ settings.display.output settings.display.mode (toString settings.display.scale) ]
        contents
    else
      contents;
in
{
  xdg.configFile = builtins.listToAttrs (map (f: {
    name = "niri/${f}";
    value = {
      text = render f;
      force = true;
    };
  }) files);
}
