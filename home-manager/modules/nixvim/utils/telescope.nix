{
  plugins.telescope = {
    enable = true;
    keymaps = {
      "<leader>fg" = "live_grep";
      "<C-p>" = {
        action = "find_files";
        options = {
          desc = "Find files";
        };
      };
    };
    extensions.fzf-native = { enable = true; };
  };
}
