{ config, settings, ... }:

let
  home = config.home.homeDirectory;
  dir = name: "${home}/${settings.homeDirs.${name}}";
in
{
  # Writes $XDG_CONFIG_HOME/user-dirs.dirs (and user-dirs.conf with
  # enabled=False, so xdg-user-dirs-update never overwrites it).
  xdg.userDirs = {
    enable = true;
    createDirectories = true;

    desktop = dir "desktop";
    documents = dir "documents";
    download = dir "download";
    music = dir "music";
    pictures = dir "pictures";
    publicShare = dir "publicShare";
    templates = dir "templates";
    videos = dir "videos";
  };
}
