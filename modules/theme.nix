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

  # Default families for system services and portals (SDDM, file pickers).
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      sansSerif = [ "IBM Plex Sans" "Symbols Nerd Font" ];
      serif = [ "IBM Plex Serif" ];
      monospace = [ "IBM Plex Mono" "Symbols Nerd Font" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
