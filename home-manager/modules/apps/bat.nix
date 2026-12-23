{ ... }:
{
  # Stylix already picks bat's theme from the active palette (base16-stylix),
  # so only the layout/pager are set here.
  programs.bat = {
    enable = true;

    config = {
      style = "numbers,changes,header";
      pager = "less -FR";
    };
  };
}
