{
  plugins = {
    lsp = {
      enable = true;
      servers = {
        # Common language servers
        bashls.enable = true;
        clangd.enable = true;
        nixd.enable = true;
        marksman.enable = true;
        jsonls.enable = true;

        # Python
        ruff.enable = true;
        pyrefly.enable = true;

        # Web
        cssls.enable = true;
        html.enable = true;
        ts_ls.enable = true;

        # Lua
        lua_ls.enable = true;
      };
      keymaps.lspBuf = {
        "gd" = "definition";
        "gD" = "references";
        "gt" = "type_definition";
        "gi" = "implementation";
        "K" = "hover";
      };
    };
    rustaceanvim.enable = true;
  };
}
