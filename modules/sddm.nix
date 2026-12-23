{ pkgs, settings, ... }:
let
  persona5 = pkgs.stdenvNoCC.mkDerivation {
    pname = "sddm-persona5-theme";
    version = "unstable-2026-12-08";

    src = pkgs.fetchFromGitHub {
      owner = "ricsrdocasro";
      repo = "sddm-persona5-theme";
      rev = "16f23333ccff1c28257454acc724a0d2d6d5af77";
      hash = "sha256-n/szTnxblaCRqQ51tMceKAj05t0jIS7nWVMlgJ1kmK4=";
    };

    installPhase = ''
      runHook preInstall

      # The upstream theme targets Qt5. SDDM on NixOS 25.11 is Qt6, so port
      # the QML imports: versioned QtQuick imports become versionless and
      # QtGraphicalEffects comes from the Qt5Compat module.
      find . -name '*.qml' -exec sed -i \
        -e 's|import QtGraphicalEffects [0-9.]*|import Qt5Compat.GraphicalEffects|' \
        -e 's|import QtQuick 2\.[0-9]*|import QtQuick|' \
        -e 's|import QtQuick\.Layouts 1\.[0-9]*|import QtQuick.Layouts|' \
        -e 's|import QtQuick\.Controls 2\.[0-9]*|import QtQuick.Controls|' \
        -e 's|import QtQuick\.VirtualKeyboard 2\.[0-9]*|import QtQuick.VirtualKeyboard|' \
        {} +

      # SDDM 0.21 picks the greeter binary from QtVersion; without this the
      # theme defaults to Qt 5 and SDDM falls back to its built-in theme.
      sed -i '/^\[SddmGreeterTheme\]/a QtVersion=6' metadata.desktop

      # Match the laptop panel so the theme fills the screen.
      sed -i \
        -e "s|^ScreenWidth=.*|ScreenWidth=${toString settings.display.width}|" \
        -e "s|^ScreenHeight=.*|ScreenHeight=${toString settings.display.height}|" \
        theme.conf

      mkdir -p $out/share/sddm/themes/persona5
      cp -r Main.qml Components Assets theme.conf metadata.desktop \
        $out/share/sddm/themes/persona5/

      runHook postInstall
    '';
  };
in
{
  environment.systemPackages = [ persona5 ];

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    theme = "persona5";
    extraPackages = with pkgs.kdePackages; [
      qt5compat
      qtdeclarative
      qtsvg
      qtvirtualkeyboard
      qtwayland
    ];
  };

  services.displayManager.defaultSession = "niri";
}
