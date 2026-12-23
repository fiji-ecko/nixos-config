{ config, lib, ... }:
let
  c = config.theme.colors;

  # eza's EZA_COLORS only accepts ANSI SGR codes, not #rrggbb.
  ansi = hex:
    let
      h = lib.removePrefix "#" hex;
      byte = s: (builtins.fromTOML "v = 0x${s}").v;
      r = byte (builtins.substring 0 2 h);
      g = byte (builtins.substring 2 2 h);
      b = byte (builtins.substring 4 2 h);
    in
    "38;2;${toString r};${toString g};${toString b}";

  ezaColors = lib.concatStringsSep ":" [
    "di=${ansi c.blueBright}"
    "ln=${ansi c.cyanBright}"
    "or=${ansi c.redBright}"
    "ex=${ansi c.greenBright}"
    "im=${ansi c.purpleBright}"
    "vi=${ansi c.purpleBright}"
    "mu=${ansi c.cyanBright}"
    "do=${ansi c.yellow}"
    "co=${ansi c.red}"
    "sc=${ansi c.green}"
    "da=${ansi c.overlay}"
    "xx=${ansi c.overlay}"
  ];
in
{
  # Fuzzy finder: Ctrl+R (history), Ctrl+T (files), Alt+C (cd).
  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
  };

  # Smart cd: `z <part>` and interactive `zi <part>` (via fzf).
  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.fish = {
    enable = true;

    shellAliases = {
      ls = "eza --icons always";
      v = "nvim";
    };

    interactiveShellInit = ''
      set -g fish_greeting

      set -gx EZA_COLORS '${ezaColors}'

      function clock --description 'tty-clock centered, with seconds, in a palette colour'
        tty-clock -c -s -b -C 4 $argv
      end

      fish_add_path "$HOME/.local/bin"

      set -gx EDITOR nvim
      set -gx ANDROID_HOME "$HOME/Android/Sdk"
      fish_add_path "$ANDROID_HOME/emulator" "$ANDROID_HOME/platform-tools"

      bind ctrl-up up-or-search
      bind ctrl-down down-or-search
    '';
  };
}
