{ pkgs, ... }:

{
  user = "fiji-ecko";
  hostname = "nixos";
  timezone = "Asia/Irkutsk";

  # Persona 5 Royal GRUB theme (SiriusAhu/Persona_5_Royal_Grub_Themes):
  # joker, mona, navi, skull, panther, fox, queen, noar, crow, violet.
  bootTheme = "joker";

  # Standard XDG user directories (relative to $HOME). Rename here to move
  # them; contents are never touched, missing ones are created on activation.
  homeDirs = {
    desktop = "Desktop";
    documents = "Documents";
    download = "Downloads";
    music = "Music";
    pictures = "Pictures";
    publicShare = "Public";
    templates = "Templates";
    videos = "Videos";
  };

  keyboard = {
    layouts = "us,ru";
    options = "grp:caps_toggle";
  };

  theme = {
    palette = "gruvbox";
    mode = "dark";
  };

  fonts = {
    mono = "IBM Plex Mono";
    monoPackage = pkgs.ibm-plex;

    symbols = "Symbols Nerd Font";
    symbolsPackage = pkgs.nerd-fonts.symbols-only;

    emoji = "Noto Color Emoji";
    emojiPackage = pkgs.noto-fonts-color-emoji;

    size = {
      applications = 11;
      terminal = 13;
    };
  };

  #   { url = "..."; hash = "sha256-..."; }  — download from internet
  #   ./wallpapers/my.png                    — local file
  wallpaper = {
    dark = {
      url = "https://w.wallhaven.cc/full/p9/wallhaven-p9pd23.png";
      hash = "sha256-7CMuETntiVUCKhUIdJzX+sf3F47GvuX2a61o4xbEzww=";
    };
    light = {
      url = "https://raw.githubusercontent.com/lunik1/nixos-logo-gruvbox-wallpaper/master/png/gruvbox-light-rainbow.png";
      hash = "sha256-z6+JLmtAk3icw28psMAmoYH9wQ6fIkqo/M8pjB06A1c=";
    };
  };

  display = {
    output = "eDP-1";
    mode = "1920x1080@60.002";
    scale = 1.1;
    width = 1920;
    height = 1080;
  };
}
