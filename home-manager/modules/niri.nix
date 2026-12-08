{ config, ... }:
let
  dir = ./files/niri;
  c = config.theme.colors;
  files = builtins.attrNames (builtins.readDir dir);

  render = name:
    if name == "config.kdl" then
      builtins.replaceStrings
        [ "@active-from@" "@active-to@" "@inactive-from@" "@inactive-to@" ]
        [ c.accent c.green c.surface c.overlay ]
        (builtins.readFile (dir + "/config.kdl"))
    else
      builtins.readFile (dir + "/${name}");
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
