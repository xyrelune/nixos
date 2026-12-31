{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.laptopConfiguration = {
    config,
    pkgs,
    ...
  }: let
    secretspath = builtins.toString inputs.secrets;
  in {
    imports = [
      self.nixosModules.laptopHardware
      self.nixosModules.niri
      self.nixosModules.ly
      self.nixosModules.pipewire
      self.nixosModules.yazi
      self.nixosModules.vim
      self.nixosModules.nvf
      self.nixosModules.tmux
      self.nixosModules.foot
      self.nixosModules.localCA
      self.nixosModules.customFonts
      self.nixosModules.wg-quick
      self.nixosModules.emacs
      self.nixosModules.home
      self.nixosModules.bash
      #self.nixosModules.fish
      # self.nixosModules.zsh
      # self.nixosModules.tailscale

      inputs.sops-nix.nixosModules.sops
    ];

    boot = {
      loader = {
        efi.canTouchEfiVariables = true;
        systemd-boot = {
          enable = true;
          configurationLimit = 3;
          edk2-uefi-shell.enable = true;
          windows = {
            "Win10" = {
              title = "Windows 10 IoT Entl LTSC";
              efiDeviceHandle = "HD0b";
            };
          };
        };
      };
    };

    hardware = {
      graphics = {
        enable = true;
        enable32Bit = true;
      };
    }; 
    services.xserver.videoDrivers = [ "modesetting" ];
    hardware.enableRedistributableFirmware = true;

    nix.settings.trusted-users = [
      "root"
      "kin"
    ];
    # boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-bore-x86_64-v3;
    boot.kernelPackages = pkgs.linuxPackages_latest;
    # nix.settings.substituters = [ "https://cache.lantian.pub/lantian" ];
    # nix.settings.trusted-public-keys = [ "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" ]
    
    networking.hostName = "laptop";

    networking.networkmanager.enable = true;
    time.timeZone = "Asia/Kolkata";
    services.timesyncd.enable = true;

    users.users.kin = {
      isNormalUser = true;
      extraGroups = ["wheel" "uinput"];
      shell = pkgs.bash;
      home = "/home/kin/";
      packages = with pkgs; [
        libnotify
        usbutils
        glib
        wine-wayland
        protontricks
        wget
        home-manager
        bat
        unzip
        zip
        sops
        swappy
        libreoffice
        fastfetch
        qbittorrent-nox
        mpv
        helium
        btop
        lutris
        android-tools
        protonup-qt
        tree
        htop
        p7zip
        blanket
        nwg-look
        lsd
        via
        streamrip
        tidal-hifi
        jellyfin-mpv-shim
        bitwarden-cli
        bitwarden-desktop
        hydra-check
        thunar
        zathura
        speedtest-cli
        vlc
        onlyoffice-desktopeditors
        teams-for-linux
        spotify
        ghostty
        zulu25
        librewolf
        (discord.override {
          withOpenASAR = true;
          withVencord = true;
        })
        webcord-vencord
        kdePackages.okular
        lsd
        waydroid-helper
        mullvad
        mullvad-vpn
        mullvad-browser
        rclone
        sone
        brave-origin
        # ladybird
        (ungoogled-chromium.override {
          enableWideVine = true;
        })
        pinentry-tty
        
        inputs.prismlauncher.packages.${pkgs.stdenv.hostPlatform.system}.prismlauncher
       
        inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.myAlacritty
      ];
    };

    virtualisation.waydroid.enable = true;
    # Newer kernel versions may need
    virtualisation.waydroid.package = pkgs.waydroid-nftables;

    
    security.polkit = {
      enable = true;
      enablePkexecWrapper = true;  
    }; 
    systemd.user.services.lxqt-polkit-agent-1 = {
      description = "lxqt-polkit-agent-1";
      wantedBy = [ "graphical-session.target" ];
      wants = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.lxqt.lxqt-policykit}/bin/lxqt-policykit-agent";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };
    
    environment.sessionVariables = {
      TERM = "xterm-256color";
      SSH_AUTH_SOCK="/home/kin/.bitwarden-ssh-agent.sock";
    };

    sops = {
      defaultSopsFile = "${secretspath}/secrets/server.yaml";
      age = {
        sshKeyPaths = ["${config.users.users.kin.home}/.ssh/id_ed25519"];
        keyFile = "/var/lib/sops-nix/key.txt";
        generateKey = true;
      };
    };

    services.gvfs.enable = true;

    nix.settings.experimental-features = ["nix-command" "flakes"];

    programs = { 
      dconf.enable = true;
      localsend.enable = true;
    };

    environment = { 
      systemPackages = with pkgs; [
        git
        #mullvad
        #mullvad-vpn
        
        inputs.xwayland-satellite.packages.${pkgs.system}.xwayland-satellite
      ];
    };

    hardware = {
      bluetooth = {
        enable = true;
        powerOnBoot = true;
        settings = {
          General = {
            Experimental = true;
            FastConnectable = true;
          };
          Policy = {
            AutoEnable = true;
          };
        };
      };
    };

    # services.sunshine = {
    #   enable = true;
    #   autoStart = true;
    #   capSysAdmin = true;
    #   openFirewall = true;
    # };
    # # security.wrappers.sunshine = {
    # #   owner = "root";
    # #   group = "root";
    # #   capabilities = "cap_sys_admin+p";
    # #   source = "${pkgs.sunshine}/bin/sunshine";
    # # };
    # hardware.uinput.enable = true;
    # hardware.opengl = {
    #   enable = true;
    #   extraPackages = with pkgs; [
    #     vpl-gpu-rt
    #     intel-media-driver
    #   ];
    # };
    
    networking.wireless.enable = false;
    networking.wireless.iwd.enable = true;
    networking.networkmanager.wifi.backend = "iwd";
    
    systemd.services.systemd-rfkill.enable = false;
    systemd.sockets.systemd-rfkill.enable = false;

    virtualisation.podman = {
      enable = true;
      dockerCompat = true; 
    };

    services.mullvad-vpn = {
      enable = true;
    };
    
    services.udev.extraRules = ''
      # Samsung VID
      SUBSYSTEM=="usb", ATTR{idVendor}=="04e8", MODE="0660", GROUP="plugdev", TAG+="uaccess"
    '';
    system.stateVersion = "25.11";
  };
}
