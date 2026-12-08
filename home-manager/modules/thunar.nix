{ config, lib, pkgs, ... }:
let
  home = lib.removeSuffix "/" config.home.homeDirectory;
in
{
  home.packages = [
    pkgs.xfce.thunar
    pkgs.xfce.thunar-volman
    pkgs.xfce.thunar-archive-plugin
    pkgs.xfce.tumbler
    pkgs.xarchiver
    pkgs.gvfs
  ];

  xdg.mimeApps.defaultApplications."inode/directory" = "thunar.desktop";

  # Keep only the folders that actually exist in this setup.
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    desktop = null;
    documents = "${home}/Documents";
    download = "${home}/Downloads";
    music = null;
    pictures = "${home}/Pictures";
    publicShare = null;
    templates = null;
    videos = null;
  };

  gtk.gtk3.bookmarks = [
    "file://${home}/nix NixOS"
  ];

  xdg.configFile."Thunar/thunarrc" = {
    force = true;
    text = ''
      [Configuration]
      LastView=ThunarDetailsView
      LastShowHidden=FALSE
      LastMenubarVisible=FALSE
      LastStatusbarVisible=TRUE
      LastLocationBar=ThunarLocationEntry
      LastSidePane=THUNAR_SIDEPANE_TYPE_SHORTCUTS
      LastDetailsViewZoomLevel=THUNAR_ZOOM_LEVEL_75_PERCENT
      LastIconViewZoomLevel=THUNAR_ZOOM_LEVEL_100_PERCENT
      LastSortColumn=THUNAR_COLUMN_NAME
      LastSortOrder=GTK_SORT_ASCENDING
      LastWindowWidth=960
      LastWindowHeight=640
      MiscDateStyle=THUNAR_DATE_STYLE_CUSTOM
      MiscDateCustomStyle=%d-%m-%Y %H:%M
      MiscFoldersFirst=TRUE
      MiscSingleClick=FALSE
      MiscOpenNewWindowAsTab=TRUE
      MiscSymbolicIconsInToolbar=TRUE
      MiscSymbolicIconsInSidepane=TRUE
      MiscUseCSD=TRUE
      MiscThumbnailMode=THUNAR_THUMBNAIL_MODE_ONLY_LOCAL
      MiscVolumeManagement=TRUE
      MiscWindowTitleStyle=THUNAR_WINDOW_TITLE_STYLE_FOLDER_NAME_WITHOUT_THUNAR_SUFFIX
    '';
  };

  xdg.configFile."Thunar/uca.xml" = {
    force = true;
    text = ''
      <?xml encoding="UTF-8" version="1.0"?>
      <actions>
      <action>
        <icon>utilities-terminal</icon>
        <name>Open in Alacritty</name>
        <submenu></submenu>
        <unique-id>1730000000000001</unique-id>
        <command>alacritty --working-directory %f</command>
        <description>Open this folder in Alacritty</description>
        <range></range>
        <patterns>*</patterns>
        <directories/>
      </action>
      <action>
        <icon>system-file-manager</icon>
        <name>Open in Yazi</name>
        <submenu></submenu>
        <unique-id>1730000000000002</unique-id>
        <command>alacritty --working-directory %f -e yazi</command>
        <description>Open this folder in Yazi</description>
        <range></range>
        <patterns>*</patterns>
        <directories/>
      </action>
      <action>
        <icon>text-editor</icon>
        <name>Edit in Nixvim</name>
        <submenu></submenu>
        <unique-id>1730000000000003</unique-id>
        <command>alacritty -e nvim %f</command>
        <description>Open this file in Nixvim</description>
        <range></range>
        <patterns>*</patterns>
        <text-files/>
      </action>
      </actions>
    '';
  };
}
