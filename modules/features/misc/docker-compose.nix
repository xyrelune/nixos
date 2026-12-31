{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.docker = {
    pkgs,
    lib,
    config,
    ...
  }: {
    sops.secrets = {
      "vaultwarden-backup.env" = {};
      "yamtrack.env" = {};
      "multi-scrobbler.env" = {};
      "recyclarr" = {};
    };
    # Runtime
    virtualisation.podman = {
        enable = true;
        defaultNetwork = {
          settings = {
            dns_enabled = false;
          };
        };
        autoPrune.enable = true;
    };

    # Enable container name DNS for all Podman networks.
    #networking.firewall.interfaces = let
    #    matchAll = if !config.networking.nftables.enable then "podman+" else "podman*";
    #in {
    #    "${matchAll}".allowedUDPPorts = [ 53 ];
    #};

    #virtualisation.oci-containers.backend = "podman";

    # Containers
    virtualisation.oci-containers.containers."multi-scrobbler" = {
        image = "docker.io/foxxmd/multi-scrobbler:latest";
        environmentFiles = [
          config.sops.secrets."multi-scrobbler.env".path
        ];
        environment = {
        "BASE_URL" = "http://192.168.0.122:9078";
        "TZ" = "Asia/Kolkata";
        };
        user = "1000:100";
        volumes = [
        "/home/kin/data/multi-scrobbler/config:/config:rw"
        ];
        ports = [
        "9078:9078/tcp"
        ];
        log-driver = "journald";
        extraOptions = [
        "--network-alias=multi-scrobbler"
        "--network=services_default"
        ];
    };
    systemd.services."podman-multi-scrobbler" = {
        serviceConfig = {
        Restart = lib.mkOverride 90 "always";
        };
        after = [
        "podman-network-services_default.service"
        ];
        requires = [
        "podman-network-services_default.service"
        ];
        partOf = [
        "podman-compose-services-root.target"
        ];
        wantedBy = [
        "podman-compose-services-root.target"
        ];
    };
    virtualisation.oci-containers.containers."recyclarr" = {
        image = "ghcr.io/recyclarr/recyclarr:9";
        environmentFiles = [
          config.sops.secrets."recyclarr".path
        ];
        environment = {
        "PGID" = "100";
        "PUID" = "1000";
        "TZ" = "Asia/Kolkata";
        };
        volumes = [
        "/home/kin/data/recyclarr:/config:rw"
        ];
        ports = [
          "7982:7982/tcp"
        ];
        log-driver = "journald";
        extraOptions = [
        "--network-alias=recyclarr"
         "--network=services_default"
         ];
    };
    systemd.services."podman-recyclarr" = {
        serviceConfig = {
        Restart = lib.mkOverride 90 "no";
        };
        after = [
        "podman-network-services_default.service"
        ];
        requires = [
        "podman-network-services_default.service"
        ];
        partOf = [
        "podman-compose-services-root.target"
        ];
        wantedBy = [
        "podman-compose-services-root.target"
        ];
    };
    virtualisation.oci-containers.containers."deluge" = {
      image = "lscr.io/linuxserver/deluge:latest";
      environment = {
        "DELUGE_LOGLEVEL" = "error";
        "PGID" = "169";
        "PUID" = "980";
        "TZ" = "Asia/Kolkata";
      };
      volumes = [
        "/home/kin/data/deluge/config:/config:rw"
        "/mnt/external-hdd/downloads:/downloads:rw"
        "/mnt/multimedia/manga:/manga:rw"
        "/mnt/multimedia/flac-music:/flac-music:rw"
      ];
      ports = [
        "8112:8112/tcp"
        "6881:6881/tcp"
        "6881:6881/udp"
        "58846:58846/tcp"
      ];
      log-driver = "journald";
      extraOptions = [
        "--network-alias=deluge"
        "--network=services_default"
      ];
    };
    systemd.services."podman-deluge" = {
      serviceConfig = {
        Restart = lib.mkOverride 90 "always";
      };
      after = [
        "podman-network-services_default.service"
      ];
      requires = [
        "podman-network-services_default.service"
      ];
      partOf = [
        "podman-compose-services-root.target"
      ];
      wantedBy = [
        "podman-compose-services-root.target"
      ];
    };
    virtualisation.oci-containers.containers."delugeflac" = {
      image = "lscr.io/linuxserver/deluge:latest";
      environment = {
        "DELUGE_LOGLEVEL" = "error";
        "PGID" = "169";
        "PUID" = "980";
        "TZ" = "Asia/Kolkata";
      };
      volumes = [
        "/home/kin/data/delugeflac/config:/config:rw"
        "/mnt/multimedia/flac-music:/flac-music:rw"
      ];
      ports = [
        "8113:8112/tcp"
        "6882:6881/tcp"
        "6882:6881/udp"
        "58847:58846/tcp"
      ];
      log-driver = "journald";
      extraOptions = [
        "--network-alias=delugeflac"
        "--network=services_default"
      ];
    };
    systemd.services."podman-delugeflac" = {
      serviceConfig = {
        Restart = lib.mkOverride 90 "always";
      };
      after = [
        "podman-network-services_default.service"
      ];
      requires = [
        "podman-network-services_default.service"
      ];
      partOf = [
        "podman-compose-services-root.target"
      ];
      wantedBy = [
        "podman-compose-services-root.target"
      ];
    };
    virtualisation.oci-containers.containers."vaultwarden-backup" = {
      image = "ttionya/vaultwarden-backup:latest";
      environmentFiles = [
        config.sops.secrets."vaultwarden-backup.env".path
      ];
      volumes = [
        "/home/kin/data/vaultwarden-backup/rclone-data:/config:rw"
        "/var/lib/vaultwarden:/bitwarden/data:rw"
      ];
      labels = {
        "compose2nix.settings.sops.secrets" = "vaultwarden-backup.env";
      };
      log-driver = "journald";
      extraOptions = [
        "--network-alias=vaultwarden-backup"
        "--network=services_default"
      ];
    };
    systemd.services."podman-vaultwarden-backup" = {
      serviceConfig = {
        Restart = lib.mkOverride 90 "always";
      };
      after = [
        "podman-network-services_default.service"
      ];
      requires = [
        "podman-network-services_default.service"
      ];
      partOf = [
        "podman-compose-services-root.target"
      ];
      wantedBy = [
        "podman-compose-services-root.target"
      ];
    };
    virtualisation.oci-containers.containers."doplarr" = {
      image = "ghcr.io/activexray/doplarr_rs:latest";
      volumes = [
        "/home/kin/data/doplarr_rs/config.toml:/config.toml:ro"
      ];
      log-driver = "journald";
      extraOptions = [
        "--network-alias=doplarr"
        "--network=services_default"
      ];
    };
    systemd.services."podman-doplarr" = {
      serviceConfig = {
        Restart = lib.mkOverride 90 "always";
      };
      after = [
        "podman-network-services_default.service"
      ];
      requires = [
        "podman-network-services_default.service"
      ];
      partOf = [
        "podman-compose-services-root.target"
      ];
      wantedBy = [
        "podman-compose-services-root.target"
      ];
    };
    virtualisation.oci-containers.containers."yamtrack" = {
      image = "ghcr.io/fuzzygrim/yamtrack";
      environmentFiles = [
        config.sops.secrets."yamtrack.env".path
      ];
      volumes = [
        "/home/kin/data/yamtrack/db:/yamtrack/db:rw"
      ];
      ports = [
        "8000:8000/tcp"
      ];
      labels = {
        "compose2nix.settings.sops.secrets" = "yamtrack.env";
      };
      dependsOn = [
        "yamtrack-redis"
      ];
      log-driver = "journald";
      extraOptions = [
        "--network-alias=yamtrack"
        "--network=services_default"
      ];
    };
    systemd.services."podman-yamtrack" = {
      serviceConfig = {
        Restart = lib.mkOverride 90 "always";
      };
      after = [
        "podman-network-services_default.service"
      ];
      requires = [
        "podman-network-services_default.service"
      ];
      partOf = [
        "podman-compose-services-root.target"
      ];
      wantedBy = [
        "podman-compose-services-root.target"
      ];
    };
    virtualisation.oci-containers.containers."yamtrack-redis" = {
      image = "docker.io/library/redis:8-alpine";
      volumes = [
        "/home/kin/data/yamtrack/redis_data:/data:rw"
      ];
      log-driver = "journald";
      extraOptions = [
        "--network-alias=redis"
        "--network=services_default"
      ];
    };
    systemd.services."podman-yamtrack-redis" = {
      serviceConfig = {
        Restart = lib.mkOverride 90 "always";
      };
      after = [
        "podman-network-services_default.service"
      ];
      requires = [
        "podman-network-services_default.service"
      ];
      partOf = [
        "podman-compose-services-root.target"
      ];
      wantedBy = [
        "podman-compose-services-root.target"
      ];
    };
    virtualisation.oci-containers.containers."komga" = {
      image = "ghcr.io/gotson/komga:latest";
      environment = {
        "SERVER_PORT" = "10060";
        "TZ" = "Asia/Kolkata";
      };
      volumes = [
        "/home/kin/data/komga/config:/config:rw"
        "/mnt/multimedia/manga:/data:rw"
      ];
      ports = [
        "10060:10060/tcp"
      ];
      user = "980:169";
      log-driver = "journald";
      extraOptions = [
        "--network-alias=komga"
        "--network=services_default"
      ];
    };
    systemd.services."podman-komga" = {
      serviceConfig = {
        Restart = lib.mkOverride 90 "always";
      };
      after = [
        "podman-network-services_default.service"
      ];
      requires = [
        "podman-network-services_default.service"
      ];
      partOf = [
        "podman-compose-services-root.target"
      ];
      wantedBy = [
        "podman-compose-services-root.target"
      ];
    };
    # Networks
    systemd.services."podman-network-services_default" = {
        path = [ pkgs.podman ];
        serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStop = "podman network rm -f services_default";
        };
        script = ''
        podman network inspect services_default || podman network create --disable-dns services_default
        '';
        partOf = [ "podman-compose-services-root.target" ];
        wantedBy = [ "podman-compose-services-root.target" ];
    };
    # Root service
    # When started, this will automatically create all resources and start
    # the containers. When stopped, this will teardown all resources.
    systemd.targets."podman-compose-services-root" = {
        unitConfig = {
        Description = "Root target generated by compose2nix.";
        };
        wantedBy = [ "multi-user.target" ];
    };
  };
}
