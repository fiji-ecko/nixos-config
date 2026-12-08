{
  plugins.none-ls = {
    enable = true;
    sources = {
      diagnostics = {
        statix.enable = true;
        markdownlint.enable = true;
      };
      formatting = {
        clang_format.enable = true;
        nixfmt.enable = true;
        markdownlint.enable = true;
        shfmt.enable = true;
        shellharden.enable = true;
        stylua.enable = true;
        prettierd = {
          enable = true;
          disableTsServerFormatter = true;
        };
      };
    };
  };
}
