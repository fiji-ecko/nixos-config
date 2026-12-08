{ config, ... }:
let
  c = config.theme.colors;
in
{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      add_newline = true;

      character = {
        success_symbol = "[❯](bold ${c.green})";
        error_symbol = "[❯](bold ${c.red})";
      };

      directory = {
        style = "${c.blue}";
      };

      git_branch = {
        style = "${c.purple}";
      };

      git_status = {
        style = "${c.yellow}";
      };
    };
  };
}
