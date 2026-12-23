{ pkgs, ... }:
{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    imports = [ ./nixvim ];
    extraPackages = with pkgs; [
      fd
      ripgrep
      cargo
      rustc
      rustfmt
      clippy
    ];
  };
}
