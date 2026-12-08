{ pkgs, ... }:
let
  sddmTheme = pkgs.catppuccin-sddm.override {
    flavor = "mocha";
    accent = "pink";
    font = "IBM Plex Mono";
    fontSize = "10";
    disableBackground = true;
  };
in
{
  environment.systemPackages = [ sddmTheme ];

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "catppuccin-mocha-pink";
    extraPackages = [ pkgs.kdePackages.qtsvg ];
  };

  services.displayManager.defaultSession = "niri";
}
