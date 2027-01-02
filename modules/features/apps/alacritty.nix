{
  self,
  inputs,
  ...
}: {
  perSystem = {
    pkgs,
      ...
  }: {
    packages.myAlacritty = inputs.wrapper-modules.wrappers.alacritty.wrap {
      inherit pkgs;
      settings = {
        font = {
          size = 11.0;
          normal = {
            family = "Iosevka Nerd Font";
            style = "Regular";
          };
          bold = {
            family = "Iosevka Nerd Font";
            style = "Bold";
          };
        };
        cursor = {
          style = {
            shape = "Block";
            blinking = "On";
          };
          blink_interval = 600;
        };
        
        scrolling.history = 10000;
        
        colors = {
          primary = {
            background = "#1a1b26";
            foreground = "#a9b1d6";
          };

          normal = {
            black = "#32344a";
            red = "#f7768e";
            green = "#9ece6a";
            yellow = "#e0af68";
            blue = "#7aa2f7";
            magenta = "#ad8ee6";
            cyan = "#449dab";
            white = "#787c99";
          };

          bright = {
            black = "#444b6a";
            red = "#ff7a93";
            green = "#b9f27c";
            yellow = "#ff9e64";
            blue = "#7da6ff";
            magenta = "#bb9af7";
            cyan = "#0db9d7";
            white = "#acb0d0";
          };
        };
      };
    };
  };
}
