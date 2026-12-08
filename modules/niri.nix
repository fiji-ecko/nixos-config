{
  programs.niri = {
    enable = true;
    # xwayland.enable = false;
  };

  security.pam.services.swaylock = {};

  # Needed by Thunar for the trash, removable drives and remote locations.
  services.gvfs.enable = true;
  services.udisks2.enable = true;
}
