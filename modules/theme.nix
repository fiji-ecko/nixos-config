{ pkgs, settings, ... }:

{
  # Required by Stylix's GTK target (Home Manager writes dconf settings).
  programs.dconf.enable = true;

  # System-level fonts, also used by the SDDM greeter.
  fonts.packages = [
    settings.fonts.monoPackage
    settings.fonts.symbolsPackage
    settings.fonts.emojiPackage
    pkgs.noto-fonts
  ];

  # Default families for system services and portals (SDDM, file pickers).
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      sansSerif = [ settings.fonts.mono settings.fonts.symbols ];
      serif = [ settings.fonts.mono ];
      monospace = [ settings.fonts.mono settings.fonts.symbols ];
      emoji = [ settings.fonts.emoji ];
    };
  };
}
