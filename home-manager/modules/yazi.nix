{ config, ... }:
let
  c = config.theme.colors;
in
{
  # Yazi is installed via home.packages; here we only ship its config.
  xdg.configFile = {
    "yazi/yazi.toml" = {
      force = true;
      text = ''
        [mgr]
        show_hidden = false
        sort_by = "natural"
        sort_dir_first = true

        [preview]
        wrap = "yes"
      '';
    };

    "yazi/keymap.toml" = {
      force = true;
      text = ''
        [mgr]
        prepend_keymap = [
          # Copy yanked files to the system clipboard as a uri-list, so they
          # can be pasted into other file managers and applications.
          { on = "y", run = [ 'shell -- for path in "$@"; do printf "file://%s\n" "$path"; done | wl-copy -t text/uri-list', "yank" ], desc = "Yank files and copy to the system clipboard" },

          # Copy the contents of the hovered image to the clipboard.
          { on = "<C-y>", run = 'shell -- wl-copy -t image/png < "$0"', desc = "Copy image content" },
        ]
      '';
    };

    "yazi/theme.toml" = {
      force = true;
      text = ''
        [mgr]
        cwd = { fg = "${c.yellow}" }
        hovered = { fg = "${c.base}", bg = "${c.accent}", bold = true }
        preview_hovered = { underline = true }
        find_keyword = { fg = "${c.yellowBright}", italic = true }
        find_position = { fg = "${c.orange}", bg = "${c.base}", italic = true }
        marker_copied = { fg = "${c.base}", bg = "${c.green}" }
        marker_cut = { fg = "${c.base}", bg = "${c.red}" }
        marker_selected = { fg = "${c.base}", bg = "${c.blue}" }
        marker_marked = { fg = "${c.base}", bg = "${c.purple}" }
        tab_active = { fg = "${c.base}", bg = "${c.accent}" }
        tab_inactive = { fg = "${c.text}", bg = "${c.surface}" }
        border_style = { fg = "${c.overlay}" }

        [status]
        mode_normal = { fg = "${c.base}", bg = "${c.green}", bold = true }
        mode_select = { fg = "${c.base}", bg = "${c.blue}", bold = true }
        mode_unset = { fg = "${c.base}", bg = "${c.orange}", bold = true }
      '';
    };
  };
}
