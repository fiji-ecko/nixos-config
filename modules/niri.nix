{
  programs.niri = {
    enable = true;
    # xwayland.enable = false;
  };

  security.pam.services.swaylock = {};

  # Needed by Yazi for the trash, removable drives and remote locations.
  services.gvfs.enable = true;
  services.udisks2.enable = true;
}
