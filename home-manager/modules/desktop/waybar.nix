{ config, lib, pkgs, osConfig, ... }:
let
  colors = config.theme.colors;
  timeZone = osConfig.time.timeZone or "";
  colorDefs = {
    "bg" = colors.mantle;
    "fg" = colors.text;
    "accent" = colors.accent;
    "hover" = if config.theme.mode == "light" then colors.black else colors.surface;
    "crust" = colors.crust;
    "surface" = colors.surface;
    "overlay" = colors.overlay;
    "clr-lang" = colors.yellow;
    "clr-weather" = colors.green;
    "clr-audio" = colors.cyan;
    "clr-audio-muted" = colors.red;
    "clr-battery" = colors.blue;
    "clr-clock" = colors.purple;
    "clr-tray" = colors.orange;
  };
  todayFormat = "<span foreground='${colors.accent}'>{}</span>";
  colorsCss = lib.concatStringsSep "\n" (
    lib.mapAttrsToList (name: value: "@define-color ${name} ${value};") colorDefs
  ) + "\n";
in
{
  programs.waybar.enable = true;

  xdg.configFile = {
    "waybar/config.jsonc" = {
      text = builtins.replaceStrings
        [ "@today@" "@timezone@" ]
        [ todayFormat timeZone ]
        (builtins.readFile ../files/waybar/config.jsonc);
      force = true;
    };
    "waybar/style.css" = {
      text = builtins.replaceStrings
        [ "@mono@" "@symbols@" ]
        [ config.theme.fonts.mono config.theme.fonts.symbols ]
        (builtins.readFile ../files/waybar/style.css);
      force = true;
    };
    "waybar/colors.css" = {
      text = colorsCss;
      force = true;
    };
    "waybar/scripts/keyboard-layout.sh" = {
      source = ../files/waybar/scripts/keyboard-layout.sh;
      executable = true;
      force = true;
    };
  };

  # Waybar is started by niri, not by a systemd unit, and Home Manager swaps
  # its config/style symlinks without notifying the running process. Reload
  # the bar after activation so a theme rebuild is visible immediately.
  home.activation.reloadWaybar = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if ${pkgs.procps}/bin/pgrep -f '^waybar( |$)' >/dev/null 2>&1; then
      ${pkgs.procps}/bin/pkill -SIGUSR2 -f '^waybar( |$)' || true
    fi
  '';
}
