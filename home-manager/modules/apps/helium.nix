{ ... }:
{
  programs.helium = {
    enable = true;

    # Chromium-based browsers use GTK for native UI on Linux. Force GTK so
    # Helium follows the GTK theme instead of its own defaults.
    flags = [
      "--ui-toolkit=gtk"
      "--gtk-version=3"
    ];

    policies = {
      ExtensionInstallForcelist = [
        "cjpalhdlnbpafiamejdnhcphjbkeiagm" # uBlock Origin
        "dbepggeogbaibhgnhhndojpepiihcmeb" # Vimium
        "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
        "gkkkcomfmldkigajkmljnbpiajbpbgdg" # TWP Translate Web Pages
      ];
    };
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = "helium.desktop";
      "x-scheme-handler/http" = "helium.desktop";
      "x-scheme-handler/https" = "helium.desktop";
      "x-scheme-handler/about" = "helium.desktop";
      "x-scheme-handler/unknown" = "helium.desktop";
      "application/pdf" = "helium.desktop";
    };
  };

  xdg.configFile."mimeapps.list".force = true;
}
