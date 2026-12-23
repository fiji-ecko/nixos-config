{ pkgs, ... }:
let
  batteryNotify = pkgs.writeShellApplication {
    name = "battery-notify";
    runtimeInputs = with pkgs; [
      coreutils
      libnotify
    ];
    text = builtins.readFile ../files/battery/notify.sh;
  };
in
{
  home.packages = [ batteryNotify ];

  systemd.user.services.battery-notify = {
    Unit.Description = "Low battery notifications (40% / 20%)";

    Service = {
      ExecStart = "${batteryNotify}/bin/battery-notify";
      Restart = "on-failure";
      RestartSec = 10;
    };

    Install.WantedBy = [ "default.target" ];
  };
}
