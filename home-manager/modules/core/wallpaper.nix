{ pkgs, settings, ... }:

let
  wallpaper = settings.wallpaper.${settings.theme.mode};

  source =
    if builtins.isAttrs wallpaper && wallpaper ? url then
      pkgs.fetchurl { inherit (wallpaper) url hash; }
    else
      wallpaper;
in
{
  # niri spawns `awww-daemon` and then points it at this stable path.
  xdg.dataFile."wallpapers/wallpaper.png".source = source;
}
