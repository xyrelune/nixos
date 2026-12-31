{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.serverConfiguration = {
    config,
    pkgs,
    ...
  }: let
    secretspath = builtins.toString inputs.secrets;
  in {
    imports = [
      self.nixosModules.serverHardware
      self.nixosModules.localCA
      self.nixosModules.vim
      self.nixosModules.nvf
      self.nixosModules.tmux
      self.nixosModules.nginx
      # self.nixosModules.searxng
      self.nixosModules.qbittorrent
      self.nixosModules.vaultwarden
      self.nixosModules.miniflux
      self.nixosModules.docker
      self.nixosModules.bash
      self.nixosModules.yazi
      #self.nixosModules.stirlingpdf
      self.nixosModules.whatmp3
      self.nixosModules.linkwarden
      self.nixosModules.wireguard
      self.nixosModules.arr
      self.nixosModules.jellyfin
      self.nixosModules.copyparty
      self.nixosModules.rclone
      self.nixosModules.radicale
      self.nixosModules.navidrome
      self.nixosModules.thelounge
      # self.nixosModules.koito
      self.nixosModules.immich
      # self.nixosModules.tinyproxy
      # self.nixosModules.tinyproxysecrets
      # self.nixosModules.headscale
      # self.nixosModules.tailscale
      #self.nixosModules.ollama

      #self.nixosModules.komga

      
      inputs.sops-nix.nixosModules.sops
    ];

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.extraModulePackages = [
      config.boot.kernelPackages.amneziawg
    ];
    boot.kernelModules = [ "amneziawg" ];
    #boot.kernelPackages = pkgs.linuxPackages_latest;
    nix.settings.experimental-features = ["nix-command" "flakes"];
    services.openssh = {
      enable = true;
      settings = {
        PubkeyAuthentication = true;
        PasswordAuthentication = false;
      };
    };
    users = {
      users = {
        kin = {
          isNormalUser = true;
          description = "kin";
          extraGroups = [ "wheel" "docker" "media" ];
          home = "/home/kin";
          openssh = {
            authorizedKeys = {
              keys = [
                "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEqwo+dVBZ/0ViHWWZzjsZdCWwrMZ0QnUo544HBKQnJb vaultwarden"
                "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBxVlxVFijFN9F++pFEZ2inr1luv21zsg/tKCdmeUnys u0_a433@localhost"
                "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID/7WjVkk+kwkriApZXtZShpLXh5H7LjinboZTe6pV4t u0_a132@waydroid"
              ];
            };
          };
        };
        media = {
          isSystemUser = true;
          group = "media";
          home = "/var/lib/media";
          createHome = true;
        };
      };
      groups = {
        media = {};
      };
    };
    
    hardware = {
      graphics.enable = true;
      nvidia.open = true;
    };
    services.xserver.videoDrivers = [ "nvidia" ];

    virtualisation.docker = {
      enable = true;
    };
    sops = {
      defaultSopsFile = "${secretspath}/secrets/server.yaml";
      age = {
        sshKeyPaths = ["${config.users.users.kin.home}/.ssh/id_ed25519"];
        keyFile = "/var/lib/sops-nix/key.txt";
        generateKey = true;
      };
      secrets = {
        lidarr_api_key = {};
        lidarr_api_env = {};
        radarr_api_key = {};
        radarr_api_env = {};
        sonarr_api_key = {};
        sonarr_api_env = {};
      };
    };
    boot.loader.grub.device = "/dev/nvme0n1p1";
    environment.systemPackages = with pkgs; [
      git
      git-lfs
      bat
      htop
      home-manager
      ntfs3g
      brightnessctl
      gh
      fastfetch
      age
      sops
      compose2nix
      unzip
      zip
      streamrip
      ffmpeg
      btop
      amneziawg-tools
    ];
    networking = {
      hostName = "server";
      useDHCP = true;
      firewall = {
        enable = false;
        allowedTCPPorts = [25575 25565 80 443 7878 8989 9696 42010];
        allowedUDPPorts = [19132 5544 25565 9];
        extraCommands = "  iptables -t mangle -A POSTROUTING -p tcp --tcp-flags SYN,RST SYN \
        -j TCPMSS --clamp-mss-to-pmtu";
      };
      interfaces = {
        enp3s0 = {
          #mtu = 1250;
          wakeOnLan.enable = true;
        };
      };
    };

    services.vsftpd = {
      enable = true;
      localUsers = true;
      writeEnable = false;
      extraConfig = ''
        local_enable=YES
        pasv_enable=YES
        pasv_min_port=40000
        pasv_max_port=40100
      '';
    };
    security.pam.services.vsftpd = {
      unixAuth = true;
    };

    swapDevices = [
      {
        device = "/.swapfile";
        size = 16 * 1024; # Size in Megabytes
      }
    ];
    time.timeZone = "Asia/Kolkata";
    system.stateVersion = "25.11"; # Did you read the comment?
  };
}
