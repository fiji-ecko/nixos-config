{ config, ... }:
{
  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "python" "toml" "bash" ];

    userSettings = {
      theme = if config.theme.mode == "dark" then "Gruvbox Dark" else "Gruvbox Light";
      ui_font_family = "IBM Plex Sans";
      ui_font_size = 16;
      buffer_font_family = "IBM Plex Mono";
      buffer_font_size = 16;
      terminal = {
        font_family = "IBM Plex Mono";
        font_size = 14;
      };
      vim_mode = true;
      relative_line_numbers = true;
      telemetry = {
        diagnostics = false;
        metrics = false;
      };
      features = {
        copilot = false;
      };
    };
  };
}
