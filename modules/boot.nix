{ ... }:
{
  boot.loader = {
    efi.canTouchEfiVariables = true;

    # systemd-boot replaces GRUB. Windows is on the same ESP, so systemd-boot
    # detects it automatically and adds a menu entry.
    systemd-boot = {
      enable = true;
      configurationLimit = 5;
      editor = false;
    };
  };
}
