{ lib, pkgs, ... }:

let
  mono = "IBM Plex Mono";
  sans = "IBM Plex Sans";
  serif = "IBM Plex Serif";
  symbols = "Symbols Nerd Font";

  sansAliases = [
    "sans-serif"
    "DejaVu Sans"
    "Noto Sans"
    "Open Sans"
    "Cantarell"
    "Ubuntu"
    "Liberation Sans"
    "Arial"
    "Helvetica"
    "Segoe UI"
    "Roboto"
    "Inter"
    "SF Pro"
    "SF Pro Text"
    "System UI"
  ];

  serifAliases = [
    "serif"
    "DejaVu Serif"
    "Noto Serif"
    "Liberation Serif"
    "Times New Roman"
  ];

  monoAliases = [
    "monospace"
    "DejaVu Sans Mono"
    "Liberation Mono"
    "JetBrains Mono"
    "JetBrainsMono Nerd Font"
  ];

  entry = family: target: ''
    <match target="pattern">
      <test name="family" qual="any">
        <string>${family}</string>
      </test>
      <edit name="family" mode="assign" binding="strong">
        <string>${target}</string>
        <string>${symbols}</string>
      </edit>
    </match>
  '';

  aliases = lib.concatStringsSep "\n" (
    (map (f: entry f sans) sansAliases)
    ++ (map (f: entry f serif) serifAliases)
    ++ (map (f: entry f mono) monoAliases)
  );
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
      sansSerif = [ sans symbols ];
      serif = [ serif ];
      monospace = [ mono symbols ];
      emoji = [ "Noto Color Emoji" ];
    };
  };

  home.file.".config/fontconfig/conf.d/99-ibm-plex.conf".text = ''
    <?xml version="1.0"?>
    <!DOCTYPE fontconfig SYSTEM "fonts.dtd">
    <fontconfig>
    ${aliases}
    </fontconfig>
  '';
}
