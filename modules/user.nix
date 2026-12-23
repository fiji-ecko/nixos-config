{ pkgs, settings, ... }:

{
  programs.fish.enable = true;

  users = {
    defaultUserShell = pkgs.fish;
    users.${settings.user} = {
      isNormalUser = true;
      extraGroups = [ "wheel" "networkmanager" ];
    };
  };
}
