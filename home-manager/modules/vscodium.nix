{ config, pkgs, ... }:
let
  colorTheme = if config.theme.mode == "dark" then "Gruvbox Dark Medium" else "Gruvbox Light Medium";
in
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscodium;
    mutableExtensionsDir = true;

    profiles.default = {
      enableUpdateCheck = false;
      enableExtensionUpdateCheck = false;

      userSettings = {
        # Fonts
        "editor.fontFamily" = "'IBM Plex Mono', monospace";
        "editor.fontSize" = 18;

        # Icons
        "workbench.iconTheme" = "material-icon-theme";
        "material-icon-theme.hidesExplorerArrows" = true;
        "workbench.tree.indent" = 14;

        # Line count
        "editor.lineNumbers" = "relative";

        # Drag & Drop
        "explorer.confirmDragAndDrop" = true;
        "explorer.confirmDelete" = true;

        # Sidebar
        "workbench.sideBar.location" = "left";

        # Statusbar
        "workbench.statusBar.visible" = false;

        # Scrollbars
        "editor.scrollbar.horizontal" = "hidden";
        "editor.scrollbar.vertical" = "hidden";

        # Minimap and decorations
        "editor.minimap.enabled" = false;
        "editor.matchBrackets" = "never";
        "editor.occurrencesHighlight" = "off";
        "editor.overviewRulerBorder" = false;
        "editor.hideCursorInOverviewRuler" = true;
        "editor.stickyScroll.enabled" = false;

        # Breadcrumbs
        "breadcrumbs.enabled" = false;

        # Excalidraw
        "excalidraw.workspaceLibraryPath" = ".";
        "excalidraw.theme" = "dark";

        # Draw.io
        "hediet.vscode-drawio.resizeImages" = null;

        # Activity bar and window controls
        "workbench.activityBar.location" = "hidden";
        "workbench.layoutControl.enabled" = false;
        "window.customTitleBarVisibility" = "never";
        "window.titleBarStyle" = "native";
        "window.menuBarVisibility" = "toggle";

        # Zoom
        "window.zoomLevel" = 2;

        # Decorations
        "explorer.decorations.badges" = false;
        "git.decorations.enabled" = false;
        "scm.diffDecorations" = "none";

        # Tabs and indentation
        "editor.tabSize" = 4;
        "editor.detectIndentation" = false;
        "workbench.editor.showTabs" = "single";

        # Cursor
        "editor.multiCursorModifier" = "ctrlCmd";
        "editor.cursorBlinking" = "solid";

        # Start page
        "workbench.startupEditor" = "none";

        # Light bulb
        "editor.lightbulb.enabled" = "off";

        # Final newline
        "files.insertFinalNewline" = true;

        # Vertical lines
        "editor.renderWhitespace" = "none";
        "editor.guides.indentation" = false;
        "workbench.tree.renderIndentGuides" = "none";
        "editor.renderLineHighlight" = "none";

        # Autosave
        "files.autoSave" = "afterDelay";

        # Updates and recommendations
        "update.mode" = "none";
        "extensions.ignoreRecommendations" = true;
        "workbench.editor.enablePreview" = false;
        "editor.showUnused" = true;

        # Vim
        "vim.handleKeys" = {
          "<C-b>" = false;
          "<C-e>" = false;
          "<C-j>" = false;
          "<C-p>" = false;
          "<C-w>" = false;
          "<C-tab>" = false;
          "<C-f>" = false;
          "<C-h>" = false;
          "<C-S-h>" = false;
          "<C-`>" = false;
          "<C-S-g>" = false;
          "<C-S-d>" = false;
          "<C-S-x>" = false;
          "<C-S-m>" = false;
          "<C-S-o>" = false;
          "<C-space>" = false;
        };

        "vim.useSystemClipboard" = true;
        "vim.leader" = "<space>";

        "vim.normalModeKeyBindingsNonRecursive" = [
          {
            before = [ "<leader>" "<enter>" ];
            commands = [ "workbench.action.terminal.toggleTerminal" ];
          }
          {
            before = [ "<leader>" "e" ];
            commands = [
              "workbench.action.toggleSidebarVisibility"
              "workbench.view.explorer"
            ];
          }
        ];

        "vim.insertModeKeyBindings" = [
          {
            before = [ "k" "k" ];
            after = [ "<Esc>" ];
          }
          {
            before = [ "K" "K" ];
            after = [ "<Esc>" ];
          }
        ];

        "editor.mouseWheelZoom" = true;

        # Theme
        "workbench.colorTheme" = colorTheme;
        "redhat.telemetry.enabled" = false;

        # File nesting
        "explorer.fileNesting.patterns" = {
          "*.ts" = "\${capture}.js";
          "*.js" = "\${capture}.js.map, \${capture}.min.js, \${capture}.d.ts";
          "*.jsx" = "\${capture}.js";
          "*.tsx" = "\${capture}.ts";
          "tsconfig.json" = "tsconfig.*.json";
          "package.json" = "package-lock.json, yarn.lock, pnpm-lock.yaml, bun.lockb, bun.lock";
          "*.sqlite" = "\${capture}.\${extname}-*";
          "*.db" = "\${capture}.\${extname}-*";
          "*.sqlite3" = "\${capture}.\${extname}-*";
          "*.db3" = "\${capture}.\${extname}-*";
          "*.sdb" = "\${capture}.\${extname}-*";
          "*.s3db" = "\${capture}.\${extname}-*";
        };
      };
    };
  };

  # VSCodium saves settings atomically (temp file + rename), which replaces the
  # Home Manager symlink with a regular file. Force the link on each activation.
  home.file."${config.xdg.configHome}/VSCodium/User/settings.json".force = true;
}
