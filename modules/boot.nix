{ pkgs, settings, ... }:
let
  personaThemes = pkgs.fetchFromGitHub {
    owner = "SiriusAhu";
    repo = "Persona_5_Royal_Grub_Themes";
    rev = "07f4660631d6002aafe9f14dfa77849e979477ac";
    hash = "sha256-/4i5Br3f7FlQcy5GFIRcycGR7gPVemElJc5uyi2LgRc=";
  };
in
{
  boot.loader = {
    efi.canTouchEfiVariables = true;

    grub = {
      enable = true;
      devices = [ "nodev" ];
      efiSupport = true;

      # /boot is the 200 MB ESP, so GRUB copies kernels/initrds there.
      # More than 2 generations (~41 MB each) would not fit next to the theme.
      configurationLimit = 2;

      # Full-screen background from theme.txt replaces NixOS' own splash.
      splashImage = null;

      # Scan for other installed OSes (Windows) on every rebuild.
      useOSProber = true;

      # Explicit UEFI chainloads, independent of os-prober.
      # Windows lives on the NixOS ESP (see hardware-configuration.nix).
      # Fedora has its own ESP on nvme0n1p5 + btrfs root, which os-prober
      # does not detect, so chainload Fedora's shim by that ESP's UUID.
      extraEntries = ''
        menuentry "Windows 11 (UEFI)" --class windows --class os {
          insmod part_gpt
          insmod fat
          search --no-floppy --fs-uuid --set=root 4017-7AB6
          chainloader /EFI/Microsoft/Boot/bootmgfw.efi
        }

        menuentry "Fedora 44 (UEFI)" --class fedora --class os {
          insmod part_gpt
          insmod fat
          search --no-floppy --fs-uuid --set=root 50EA-3315
          chainloader /EFI/fedora/shimx64.efi
        }
      '';

      theme = "${personaThemes}/themes/${settings.bootTheme}";
    };

    systemd-boot.enable = false;
  };
}
