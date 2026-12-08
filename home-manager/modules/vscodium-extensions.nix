{ pkgs, ... }:
let
  vscodiumExtensions = pkgs.writeShellApplication {
    name = "vscodium-extensions";
    runtimeInputs = [
      pkgs.vscodium
      pkgs.gnugrep
      pkgs.procps
    ];
    text = ''
      extensions=(
        hediet.vscode-drawio
        jdinhlife.gruvbox
        jnoortheen.nix-ide
        metaphore.kanagawa-vscode-color-theme
        ms-python.debugpy
        ms-python.python
        ms-python.vscode-python-envs
        nszihan.vscode-dracula-colorful
        pkief.material-icon-theme
        pomdtr.excalidraw-editor
        saoudrizwan.claude-dev
        tamasfe.even-better-toml
        v1hz.kdl
        vscodevim.vim
      )

      if pgrep -x codium >/dev/null 2>&1; then
        echo "VSCodium is running. Restart it after the extensions are installed."
      fi

      installed="$(codium --list-extensions 2>/dev/null || true)"
      failed=()

      for extension in "''${extensions[@]}"; do
        if grep -Fxq "$extension" <<< "$installed"; then
          echo "skip:    $extension"
        else
          echo "install: $extension"
          if codium --install-extension "$extension" --force; then
            echo "ok:      $extension"
          else
            echo "failed:  $extension" >&2
            failed+=("$extension")
          fi
        fi
      done

      if (( ''${#failed[@]} > 0 )); then
        echo
        echo "Some extensions could not be installed:" >&2
        printf '  %s\n' "''${failed[@]}" >&2
        exit 1
      fi
    '';
  };
in
{
  home.packages = [ vscodiumExtensions ];
}
