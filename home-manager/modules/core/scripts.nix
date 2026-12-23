{ pkgs, ... }:
let
  preamble = ''
    set -e
    cd "$HOME/nix"

    # Flake attribute matching the theme currently written to /etc/theme-mode.
    theme_attr() {
      if [ "$(cat /etc/theme-mode 2>/dev/null)" = "light" ]; then
        echo nixos-light
      else
        echo nixos
      fi
    }
  '';

  wallpaper = ''awww img "$HOME/.local/share/wallpapers/wallpaper.png" >/dev/null 2>&1 || true'';

  # Restart Waybar through niri with a fresh locale archive path. Existing
  # sessions still carry the old LOCALE_ARCHIVE_2_27 store path, which makes
  # Waybar's en_GB.UTF-8 calendar locale unavailable until re-login.
  restartWaybar = ''
    if [ -n "''${NIRI_SOCKET:-}" ] && ${pkgs.procps}/bin/pgrep -f '^waybar( |$)' >/dev/null 2>&1; then
      ${pkgs.procps}/bin/pkill -f '^waybar( |$)' || true
      ${pkgs.procps}/bin/pkill -f '/waybar/scripts/keyboard-layout\.sh' || true
      sleep 0.2
      niri msg action spawn-sh -- "env -u LOCALE_ARCHIVE_2_27 LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive waybar" >/dev/null 2>&1 || true
    fi
  '';

  mkScript = name: body:
    pkgs.writeShellScriptBin name (preamble + "\n" +  body);
in
{
  home.packages = [
    (mkScript "rebuild" ''
      sudo nixos-rebuild switch --flake ".#$(theme_attr)" "$@"
      ${wallpaper}
      ${restartWaybar}
    '')

    (mkScript "theme" ''
      mode="''${1:-}"
      switch() {
        sudo nixos-rebuild switch --flake "$1"
        ${wallpaper}
        ${restartWaybar}
      }

      case "$mode" in
        dark) switch .#nixos ;;
        light) switch .#nixos-light ;;
        toggle)
          if [ "$(theme_attr)" = "nixos" ]; then
            switch .#nixos-light
          else
            switch .#nixos
          fi
          ;;
        *) echo "usage: theme [dark|light|toggle]" >&2; exit 1 ;;
      esac
    '')

    (mkScript "update" ''
      if [ "$#" -eq 0 ]; then
        echo "usage: update <input>...  (for example: update opencode happ-nixos)" >&2
        exit 1
      fi
      exec nix flake update "$@"
    '')
  ];
}
