{ pkgs, ... }:

let
  mainFont = "IBM Plex Mono";
  symbols = "Symbols Nerd Font";

  families = [
    "sans-serif"
    "serif"
    "monospace"
    "DejaVu Sans"
    "DejaVu Serif"
    "DejaVu Sans Mono"
    "Noto Sans"
    "Noto Serif"
    "Open Sans"
    "Cantarell"
    "Ubuntu"
    "Liberation Sans"
    "Liberation Serif"
    "Liberation Mono"
    "Arial"
    "Helvetica"
    "Times New Roman"
    "Segoe UI"
    "Roboto"
    "Inter"
    "SF Pro"
    "SF Pro Text"
    "System UI"
    "JetBrainsMono Nerd Font"
    "JetBrains Mono"
  ];

  aliases = builtins.concatStringsSep "\n" (map (family: ''
    <match target="pattern">
      <test name="family" qual="any">
        <string>${family}</string>
      </test>
      <edit name="family" mode="assign" binding="strong">
        <string>${mainFont}</string>
        <string>${symbols}</string>
      </edit>
    </match>
  '') families);
in
{
  home.packages = with pkgs; [
    ibm-plex
    nerd-fonts.symbols-only
    noto-fonts
    noto-fonts-color-emoji
  ];

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      sansSerif = [ mainFont symbols ];
      serif = [ mainFont ];
      monospace = [ mainFont symbols ];
      emoji = [ "Noto Color Emoji" ];
    };
  };

  home.file.".config/fontconfig/conf.d/99-ibm-plex-mono.conf".text = ''
    <?xml version="1.0"?>
    <!DOCTYPE fontconfig SYSTEM "fonts.dtd">
    <fontconfig>
    ${aliases}
    </fontconfig>
  '';

  gtk = {
    enable = true;
    font = {
      name = mainFont;
      size = 11;
    };
  };
}
