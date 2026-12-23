{ pkgs, settings, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules
    ];

  networking.hostName = settings.hostname;

  environment.systemPackages = [ pkgs.home-manager ];

  # Marker read by the `theme` helper to know which profile is active.
  environment.etc."theme-mode".text = settings.theme.mode;

  system.stateVersion = "25.11";
}
