{
  imports = [
    ./core/theme.nix
    ./core/fonts.nix
    ./core/wallpaper.nix
    ./core/scripts.nix
    ./core/xdg.nix

    ./desktop/niri.nix
    ./desktop/waybar.nix
    ./desktop/swaylock.nix
    ./desktop/swayidle.nix
    ./desktop/dunst.nix
    ./desktop/battery-notify.nix
    ./desktop/rofi.nix

    ./apps/fastfetch.nix
    ./apps/cava.nix
    ./apps/bat.nix
    ./apps/kitty.nix
    ./apps/tmux.nix
    ./apps/fish.nix
    ./apps/starship.nix
    ./apps/yazi.nix
    ./apps/zed.nix
    ./apps/nixvim.nix
    ./apps/helium.nix
  ];
}
