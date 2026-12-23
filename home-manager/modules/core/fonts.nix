{ config, ... }:

let
  mono = config.theme.fonts.mono;
  symbols = config.theme.fonts.symbols;
in
{
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      sansSerif = [ mono symbols ];
      serif = [ mono ];
      monospace = [ mono symbols ];
      emoji = [ config.theme.fonts.emoji ];
    };
  };

  # Any family we do not install falls back to the configured mono font, so UI
  # and web text that hardcodes "Helvetica"/"Roboto"/"Segoe UI"/… still renders
  # as that font. `append_last` keeps Noto Color Emoji (appended earlier by
  # fontconfig) ahead of this fallback.
  home.file.".config/fontconfig/conf.d/99-mono-fallback.conf".text = ''
    <?xml version="1.0"?>
    <!DOCTYPE fontconfig SYSTEM "fonts.dtd">
    <fontconfig>
      <match target="pattern">
        <edit name="family" mode="append_last" binding="strong">
          <string>${mono}</string>
        </edit>
      </match>
    </fontconfig>
  '';
}
