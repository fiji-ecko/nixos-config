{ config, pkgs, ... }:
let
  c = config.theme.colors;
  iconTheme = if config.theme.mode == "dark" then "Papirus-Dark" else "Papirus-Light";
  rofiTheme = if config.theme.mode == "dark" then "gruvbox-dark" else "gruvbox-light";
in
{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
  };

  xdg.configFile."rofi/config.rasi" = {
    force = true;
    text = ''
      @theme "${rofiTheme}"

      configuration {
        modes: "drun,window,run";
        show-icons: true;
        icon-theme: "${iconTheme}";
        drun-display-format: "{name}";
        display-drun: "Apps";
        display-window: "Windows";
        display-run: "Run";
      }

      * {
        font: "${config.theme.fonts.mono} 12";
        selected-normal-background: ${c.accent};
        selected-normal-foreground: ${c.base};
      }

      window {
        border: 2px;
        border-radius: 8px;
        border-color: ${c.accent};
      }
    '';
  };
}
