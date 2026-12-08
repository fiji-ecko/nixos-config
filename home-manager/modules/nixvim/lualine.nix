{ hmConfig, ... }:
{
  plugins.lualine = {
    enable = true;
    settings.options = {
      theme = if hmConfig.theme.mode == "dark" then "gruvbox_dark" else "gruvbox_light";
      globalstatus = true;
    };
  };
}
