{
  pkgs,
  ...
}:
{
  # Make dark mode the default for the whole session, including apps that
  # don't read the GTK/Qt config files directly (Electron, portals, etc.).
  programs.dconf.enable = true;

  environment.sessionVariables = {
    GTK_THEME = "catppuccin-mocha-pink-standard";
    QT_QPA_PLATFORMTHEME = "gtk3";
    QT_STYLE_OVERRIDE = "kvantum";
  };

  # Fonts used by the SDDM greeter, which runs outside the user session.
  fonts.packages = [ pkgs.ibm-plex ];
}
