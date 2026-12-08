{ ... }:
{
  boot.loader = {
    efi.canTouchEfiVariables = true;

    # GRUB replaces systemd-boot.
    systemd-boot.enable = false;

    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";

      # Add Windows (and any other OS found) to the menu.
      useOSProber = true;
    };
  };
}
