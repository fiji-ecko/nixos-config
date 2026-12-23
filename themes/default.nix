# Выбирает палитру из themes/<palette>.nix по имени и режиму.
{ palette ? "gruvbox", mode ? "dark" }:

let
  file = ./. + "/${palette}.nix";
  paletteData = import file;
in
if !(builtins.pathExists file) then
  throw "Unknown theme palette '${palette}'. Add themes/${palette}.nix first."
else if !(builtins.hasAttr mode paletteData) then
  throw "Theme '${palette}' has no '${mode}' variant."
else
  paletteData.${mode} // {
    inherit palette mode;
  }
