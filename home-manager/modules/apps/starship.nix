{
  # Mirrors .config/starship.toml from Andrey0189/arch-dotfiles ("ampersand").
  programs.starship = {
    enable = true;
    enableFishIntegration = true;

    settings = {
      add_newline = true;

      hostname = {
        format = "[$ssh_symbol$hostname]($style) ";
        ssh_only = false;
        style = "bold purple";
      };

      username = {
        format = "[$user]($style)@";
        show_always = true;
        style_user = "bold yellow";
      };

      directory = {
        read_only = " 🔒";
        truncation_symbol = "…/";
      };

      character = {
        error_symbol = "[ & ](bold red)";
        success_symbol = "[ & ](bold green)";
      };

      battery.disabled = true;
    };
  };
}
