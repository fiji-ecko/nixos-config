{
  # Only this system service should run; do not enable the per-user
  # syncthing.service, otherwise both instances fight over the GUI and config.
  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    user = "fiji-ecko";
    dataDir = "/home/fiji-ecko";
    configDir = "/home/fiji-ecko/.config/syncthing";

    # Make Nix the source of truth for devices and folders.
    overrideDevices = true;
    overrideFolders = true;

    settings = {
      devices = {
        "pixel-obsidian" = {
          id = "WNI6KZM-GKVV2Z6-U3WRPXW-4GEWAXU-TAUVNFJ-GON6RBY-OW73VIU-CPEPBQ2";
          name = "pixel-obsidian";
          addresses = [ "dynamic" ];
          numConnections = 1;
        };

        nixos = {
          id = "TSL74LV-O4WEW7C-R6OL74Q-KLM4APE-3MWWXAF-3OYZP4F-JHMXEQH-AGZ6OAP";
          name = "nixos";
          addresses = [ "dynamic" ];
        };
      };

      folders = {
        "notes-obsidian" = {
          id = "notes-obsidian";
          label = "";
          path = "/home/fiji-ecko/Documents/Notes";
          type = "sendreceive";
          devices = [ "pixel-obsidian" "nixos" ];
          filesystemType = "basic";
          rescanIntervalS = 3600;
          fsWatcherEnabled = true;
          fsWatcherDelayS = 10;
          fsWatcherTimeoutS = 0;
          ignorePerms = false;
          autoNormalize = true;
          minDiskFree = {
            value = 1;
            unit = "%";
          };
          versioning = {
            type = "trashcan";
            params.cleanoutDays = "50";
            cleanupIntervalS = 3600;
          };
        };

        "dot-obsidian" = {
          id = "dot-obsidian";
          label = "";
          path = "/home/fiji-ecko/Documents/Notes/.obsidian";
          type = "sendonly";
          devices = [ "pixel-obsidian" "nixos" ];
          filesystemType = "basic";
          rescanIntervalS = 3600;
          fsWatcherEnabled = true;
          fsWatcherDelayS = 10;
          fsWatcherTimeoutS = 0;
          ignorePerms = false;
          autoNormalize = true;
          minDiskFree = {
            value = 1;
            unit = "%";
          };
          versioning = {
            type = "trashcan";
            params.cleanoutDays = "50";
            cleanupIntervalS = 3600;
          };
        };
      };
    };
  };
}
