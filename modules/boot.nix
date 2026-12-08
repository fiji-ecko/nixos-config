{ ... }:
{
  boot.loader = {
    efi.canTouchEfiVariables = true;

    # systemd-boot replaces GRUB.
    systemd-boot.enable = true;
  };
}
