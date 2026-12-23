{
  plugins.nvim-tree = {
    enable = true;
    openOnSetupFile = true;
    settings = {
      auto_reload_on_write = true;
      on_attach.__raw = ''
        function(bufnr)
          local api = require("nvim-tree.api")
          api.config.mappings.default_on_attach(bufnr)
          vim.keymap.set("n", "<C-e>", api.tree.close, {
            buffer = bufnr,
            desc = "nvim-tree: Close",
            noremap = true,
            silent = true,
            nowait = true,
          })
        end
      '';
    };
  };
}
