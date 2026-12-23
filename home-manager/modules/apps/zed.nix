{ config, ... }:
{
  programs.zed-editor = {
    enable = true;
    extensions = [ "nix" "python" "toml" "bash" ];

    userSettings = {
      theme = if config.theme.mode == "dark" then "Gruvbox Dark" else "Gruvbox Light";
      ui_font_family = config.theme.fonts.mono;
      ui_font_size = 16;
      buffer_font_family = config.theme.fonts.mono;
      buffer_font_size = 16;
      terminal = {
        font_family = config.theme.fonts.mono;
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
