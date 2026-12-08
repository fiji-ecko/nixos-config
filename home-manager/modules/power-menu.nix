{ config, pkgs, ... }:
let
  colors = config.theme.colors;

  wlogout = pkgs.wlogout.overrideAttrs (old: {
    patches = (old.patches or []) ++ [ ./files/wlogout/centered-grid.patch ];
  });

  powerMenu = pkgs.writeShellApplication {
    name = "power-menu";
    runtimeInputs = [ wlogout pkgs.grim pkgs.imagemagick ];
    text = ''
      cache_dir="''${XDG_RUNTIME_DIR:-/tmp}/power-menu"
      mkdir -p "$cache_dir"

      css="$cache_dir/style.css"
      cat "''${XDG_CONFIG_HOME:-$HOME/.config}/wlogout/style.css" > "$css" 2>/dev/null || true

      screenshot="$cache_dir/screenshot.png"
      background="$cache_dir/background.png"
      if grim -s 1 "$screenshot"; then
        if magick "$screenshot" \
          -blur 0x12 \
          -fill "${colors.crust}" \
          -colorize 55% \
          "$background"; then
          cat >> "$css" <<EOF
      window {
        background-image: url("$background");
        background-size: 100% 100%;
        background-position: center;
        background-repeat: no-repeat;
      }
      EOF
        fi
      fi

      exec wlogout --css "$css" \
        --buttons-per-row 3 \
        --margin-top 90 \
        --margin-bottom 90 \
        --margin-left 280 \
        --margin-right 280 \
        --row-spacing 18 \
        --column-spacing 18
    '';
  };
in
{
  programs.wlogout = {
    enable = true;
    package = wlogout;

    layout = [
      {
        label = "lock";
        action = "${config.programs.swaylock.package}/bin/swaylock -f";
        text = "Lock";
        keybind = "l";
      }
      {
        label = "suspend";
        action = "${pkgs.systemd}/bin/systemctl suspend";
        text = "Suspend";
        keybind = "u";
      }
      {
        label = "logout";
        action = "${pkgs.niri}/bin/niri msg action quit";
        text = "Logout";
        keybind = "e";
      }
      {
        label = "reboot";
        action = "${pkgs.systemd}/bin/systemctl reboot";
        text = "Restart";
        keybind = "r";
      }
      {
        label = "shutdown";
        action = "${pkgs.systemd}/bin/systemctl poweroff";
        text = "Shutdown";
        keybind = "s";
      }
    ];

    style = ''
      * {
        background-image: none;
        box-shadow: none;
        font-family: "IBM Plex Mono";
      }

      window {
        background-color: ${colors.crust};
      }

      button {
        background-color: ${colors.base};
        background-repeat: no-repeat;
        background-position: center 40%;
        background-size: 36%;
        color: ${colors.text};
        border-style: solid;
        border-width: 3px;
        border-radius: 14px;
      }

      button:focus {
        background-color: ${colors.base};
        outline-style: none;
      }

      button:hover,
      button:active {
        background-color: ${colors.surface};
      }

      label {
        font-size: 18px;
        font-weight: 600;
        letter-spacing: 1px;
        padding-bottom: 1.2em;
      }

      #lock {
        border-color: ${colors.blue};
        background-image: url("${wlogout}/share/wlogout/icons/lock.png");
      }

      #suspend {
        border-color: ${colors.purple};
        background-image: url("${wlogout}/share/wlogout/icons/suspend.png");
      }

      #logout {
        border-color: ${colors.yellow};
        background-image: url("${wlogout}/share/wlogout/icons/logout.png");
      }

      #reboot {
        border-color: ${colors.green};
        background-image: url("${wlogout}/share/wlogout/icons/reboot.png");
      }

      #shutdown {
        border-color: ${colors.accent};
        background-image: url("${wlogout}/share/wlogout/icons/shutdown.png");
      }
    '';
  };

  home.packages = [ powerMenu ];
}
