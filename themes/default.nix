# Theme selector. `mode` is "dark" or "light".
{ mode }:
(import ./gruvbox.nix).${mode}
