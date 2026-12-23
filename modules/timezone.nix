{ settings, ... }:

{
  time.timeZone = settings.timezone;

  # Waybar uses en_GB.UTF-8 for Monday-first calendar and date formatting.
  i18n.extraLocales = [ "en_GB.UTF-8/UTF-8" ];
}
