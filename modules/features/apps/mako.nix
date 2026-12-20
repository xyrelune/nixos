{
  self,
  inputs,
  ...
}: {
  perSystem = {
    pkgs,
    ...
  }: {
    packages.myMako = inputs.wrapper-modules.wrappers.mako.wrap {
      inherit pkgs;
      settings = {
        sort = "-time";
        font = "JetBrainsMono Nerd Font Mono";
        layer = "overlay";
        anchor = "top-right";
        default-timeout = 5000;
        width = 300;
        height = 110;
        padding = "0,15,20";
        background-color = "#1a1b26";
        text-color = "#a9b1d6";
        border-color = "#7aa2f7";
        progress-color = "#444b6a";
        
        "urgency=low" = {
          border-color = "#565f89";
        };
        
        "urgency=normal" = {
          border-color = "#e0af68";
        };
        
        "urgency=high" = {
          border-color = "#f7768e";
          default-timeout = 0;
        };
      };
    };
  };
}
