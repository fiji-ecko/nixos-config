# Theme selector. `mode` is "dark" or "light".
{ mode }:
let
  palettes = {
    dark = {
      mode = "dark";
      polarity = "dark";
      scheme = "gruvbox-dark-medium";
      colors = {
        base = "#282828";
        mantle = "#1d2021";
        crust = "#161616";
        surface = "#3c3836";
        black = "#504945";
        overlay = "#665c54";
        text = "#ebdbb2";
        white = "#fbf1c7";
        accent = "#d65d0e";

        red = "#cc241d";
        redBright = "#fb4934";
        orange = "#d65d0e";
        yellow = "#d79921";
        yellowBright = "#fabd2f";
        green = "#98971a";
        greenBright = "#b8bb26";
        cyan = "#689d6a";
        cyanBright = "#8ec07c";
        blue = "#458588";
        blueBright = "#83a598";
        purple = "#b16286";
        purpleBright = "#d3869b";
      };
    };

    light = {
      mode = "light";
      polarity = "light";
      scheme = "gruvbox-light-medium";
      colors = {
        base = "#fbf1c7";
        mantle = "#ebdbb2";
        crust = "#d5c4a1";
        surface = "#ebdbb2";
        black = "#bdae93";
        overlay = "#7c6f64";
        text = "#3c3836";
        white = "#282828";
        accent = "#af3a03";

        red = "#9d0006";
        redBright = "#cc241d";
        orange = "#af3a03";
        yellow = "#b57614";
        yellowBright = "#d79921";
        green = "#79740e";
        greenBright = "#98971a";
        cyan = "#427b58";
        cyanBright = "#689d6a";
        blue = "#076678";
        blueBright = "#458588";
        purple = "#8f3f71";
        purpleBright = "#b16286";
      };
    };
  };
in
palettes.${mode}
