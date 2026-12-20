{
  self,
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.waybar = moduleWithSystem ({
    pkgs,
    lib,
    self',
    ...
  }: {
    programs.waybar = {
      enable = true;
      package = self'.packages.myWaybar;
    };
  });
  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages.myWaybar = inputs.wrapper-modules.wrappers.waybar.wrap {
      inherit pkgs;
      settings = {
        layer = "top";
        position = "top";
        height = 25;
        spacing = 15;
        modules-left = ["niri/workspaces" ];
        modules-center = [];
        modules-right = ["tray" "custom/seperator" "cpu" "memory" "battery"  "clock#date" "clock#time"];
        "cpu" = {
          interval = 10;
          format = "Cpu:{usage}%";
        };
        "memory" = {
          interval = 30;
          format = "Ram:{}%";
        };
        "battery" = {
          format = "Bat:{capacity}%";
        };
        "clock#date" = {
          format = "{:%a %d/%m}";
        };
        "clock#time" = {
          format = "{:%I:%M %p} ";
          interval = 1;
        };
        "custom/seperator" = {
          format = "|";
          tooltip = false;
        };
        "tray" = {
          spacing = 5;
        };
      };
      "style.css".content = ''
          #waybar {
            font-family: 'Iosevka Nerd Font Propo';
            font-size: 16px;
            font-weight: normal;
            background-color: rgba(26, 27, 38, 1);
        }
        
        #cpu {
            color: #e0af68;
        }
        
        #memory {
            color: #9ece6a;
        }
        
        #battery {
            color: #f7768e;
        }
        
        #clock.date {
            color: #ff9e64;
        }
        
        #clock.time {
            color: #bb9af7;
        }
        
        #window {
            color: #787c99;
        }
        
        #workspaces button {
            all: initial;
            color: #565f89;
            padding: 0 8px;
            margin: 0;
        }
        
        #workspaces button.active {
            color: #7aa2f7;
        }
        
        #workspaces button:hover {
            color: #a9b1d6;
        }
        
        #custom-seperator {
            color: #444b6a;
            padding: 0;
        }
      '';
    };
  };
}
