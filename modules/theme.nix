{
  pkgs,
  ...
}:
{
  # Required by Stylix's GTK target (Home Manager writes dconf settings).
  programs.dconf.enable = true;

  # System-level fonts, also used by the SDDM greeter.
  fonts.packages = with pkgs; [
    ibm-plex
    noto-fonts
    noto-fonts-color-emoji
  ];
}
