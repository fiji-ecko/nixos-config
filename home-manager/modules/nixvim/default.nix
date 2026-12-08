{ hmConfig, ... }:
let
  colors = hmConfig.theme.colors;
in
{
  imports = [
    ./bufferline.nix
    ./cmp.nix
    ./git.nix
    ./lualine.nix
    ./lsp/default.nix
    ./lsp/fidget.nix
    ./lsp/none-ls.nix
    ./lsp/trouble.nix
    ./nvim-tree.nix
    ./options.nix
    ./treesitter.nix
    ./utils/auto-pairs.nix
    ./utils/autosave.nix
    ./utils/lazygit.nix
    ./utils/render-markdown.nix
    ./utils/telescope.nix
    ./utils/toggleterm.nix
    ./utils/which-key.nix
    ./utils/wilder.nix
  ];

  dependencies.gcc.package = null;
  plugins.web-devicons.enable = true;

  colorschemes.catppuccin = {
    enable = true;
    settings = {
      flavour = "mocha";
      color_overrides.mocha = {
        base = colors.base;
        mantle = colors.mantle;
        crust = colors.crust;
        surface0 = colors.surface;
        surface1 = colors.black;
        surface2 = colors.black;
        overlay0 = colors.overlay;
        overlay1 = colors.overlay;
        overlay2 = colors.overlay;
        text = colors.text;
        subtext0 = colors.text;
        subtext1 = colors.text;
        red = colors.red;
        maroon = colors.redBright;
        peach = colors.orange;
        yellow = colors.yellow;
        green = colors.green;
        teal = colors.cyan;
        sky = colors.cyanBright;
        blue = colors.blue;
        sapphire = colors.blueBright;
        lavender = colors.purpleBright;
        mauve = colors.purple;
        pink = colors.accent;
        flamingo = colors.redBright;
        rosewater = colors.accent;
      };
    };
  };

  diagnostic.settings = { virtual_lines.current_line = true; };

  extraConfigVim = ''
    autocmd BufRead,BufNewFile *.pl set filetype=prolog
  '';

  globals.mapleader = "<C>";

  keymaps = [
    # File manager
    {
      key = "<C-e>";
      action = "<CMD>NvimTreeToggle<CR>";
      options.desc = "Toggle NvimTree";
    }

    # File
    {
      # Format file
      key = "<leader>fm";
      action = "<CMD>lua vim.lsp.buf.format()<CR>";
      options.desc = "Format the current buffer";
    }

    # Git
    {
      key = "<leader>gtb";
      action = "<CMD>Gitsigns toggle_current_line_blame<CR>";
      options.desc = "Gitsigns current line blame";
    }
    {
      key = "<leader>gtd";
      action = "<CMD>Gitsigns toggle_deleted<CR>";
      options.desc = "Gitsigns deleted";
    }
    {
      key = "<leader>gd";
      action = "<CMD>Gitsigns diffthis<CR>";
      options.desc = "Gitsigns diff this buffer";
    }
    {
      key = "<leader>grh";
      action = "<CMD>Gitsigns reset_hunk<CR>";
      options.desc = "Gitsigns reset hunk";
    }
    {
      key = "<leader>grb";
      action = "<CMD>Gitsigns reset_buffer<CR>";
      options.desc = "Gitsigns reset current buffer";
    }

    # Tabs
    {
      mode = "n";
      key = "<leader>tn";
      action = "<CMD>tabnew<CR>";
      options.desc = "Create new tab";
    }
    {
      mode = "n";
      key = "<leader>td";
      action = "<CMD>tabclose<CR>";
      options.desc = "Close tab";
    }
    {
      mode = "n";
      key = "<leader>ts";
      action = "<CMD>tabnext<CR>";
      options.desc = "Go to the sub-sequent tab";
    }
    {
      mode = "n";
      key = "<leader>tp";
      action = "<CMD>tabprevious<CR>";
      options.desc = "Go to the previous tab";
    }

    # LazyGit
    {
      mode = "n";
      key = "<leader>lg";
      action = "<cmd>LazyGit<CR>";
      options = {
        desc = "LazyGit";
      };
    }

    # Terminal
    {
      # Escape terminal mode using ESC
      mode = "t";
      key = "<esc>";
      action = "<C-\\><C-n>";
      options.desc = "Escape terminal mode";
    }

    # Trouble
    {
      key = "<leader>dt";
      action = "<CMD>Trouble diagnostics toggle<CR>";
      options.desc = "Toggle trouble";
    }
  ];
}
