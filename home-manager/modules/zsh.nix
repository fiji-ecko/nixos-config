{ config, ... }:
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history.size = 10000;
    history.path = "${config.xdg.dataHome}/zsh/history";

    shellAliases = {
      v = "nvim";
      y = "yazi";
      ls = "eza --icons";
      ll = "eza -la --icons";
      cat = "bat";
      ".." = "cd ..";
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
    };

    initContent = ''
      eval "$(zoxide init zsh)"
    '';
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };
}
