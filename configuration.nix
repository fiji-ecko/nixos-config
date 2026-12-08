{ pkgs, config, hostname, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./modules
    ];

  networking.hostName = hostname; 

  environment.systemPackages = [ pkgs.home-manager ];

  system.stateVersion = "25.11"; 
}
