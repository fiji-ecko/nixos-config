{ pkgs, config, hostname, themeMode, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules
    ];

  networking.hostName = hostname;

  environment.systemPackages = [ pkgs.home-manager ];

  # Marker read by the `theme` helper to know which profile is active.
  environment.etc."theme-mode".text = themeMode;

  system.stateVersion = "25.11";
}
