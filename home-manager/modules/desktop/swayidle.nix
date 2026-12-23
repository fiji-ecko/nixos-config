{ config, pkgs, ... }:
let
  swaylock = "${config.programs.swaylock.package}/bin/swaylock";
  niri = "${pkgs.niri}/bin/niri";
  brightnessctl = "${pkgs.brightnessctl}/bin/brightnessctl";
  systemctl = "${pkgs.systemd}/bin/systemctl";
in
{
  services.swayidle = {
    enable = true;

    timeouts = [
      # Dim the screen first, then lock, turn the display off and suspend.
      {
        timeout = 240;
        command = "${brightnessctl} --class=backlight --save set 15%";
        resumeCommand = "${brightnessctl} --class=backlight --restore";
      }
      {
        timeout = 300;
        command = "${swaylock} -f";
      }
      {
        timeout = 600;
        command = "${niri} msg action power-off-monitors";
        resumeCommand = "${niri} msg action power-on-monitors";
      }
      {
        timeout = 1800;
        command = "${systemctl} suspend";
      }
    ];

    events = [
      # Always lock before sleeping, and wake the displays back up on resume.
      { event = "before-sleep"; command = "${swaylock} -f"; }
      { event = "after-resume"; command = "${niri} msg action power-on-monitors"; }
    ];
  };
}
