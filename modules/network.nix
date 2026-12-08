{ config, lib, pkgs, ... }:

{
  networking.networkmanager.enable = true;
  networking.firewall.allowedUDPPorts = [ 53 67 68 ];

  networking.nat = {
    enable = true;
    externalInterface = "wlp0s20f3";
  };
  networking.firewall.trustedInterfaces = [ "wlp0s20f3" ];
}
