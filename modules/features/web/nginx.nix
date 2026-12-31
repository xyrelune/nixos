{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.nginx = {
    config,
    ...
  }: {
    services.nginx = {
      enable = true;
     
      # recommendedGzipSettings = true;
      # recommendedProxySettings = true;
      # recommendedTlsSettings = true;
      # recommendedOptimisation = true;
      clientMaxBodySize = "102400m";
      virtualHosts = {
        "vault.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
        };
        "search.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
        };
        "search.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://unix:${config.services.anubis.instances.search.settings.BIND}";
          };
        };
        "radicale.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:5232";
          };
        };
        "sonic.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:4533";
          };
        };
        "koito.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:4110";
          };
        };
        "wireguard.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/some-secret-path/" = {
            proxyPass = "http://127.0.0.1:44422";
            proxyWebsockets = true;

            extraConfig = ''
              proxy_buffering off;
              proxy_cache off;
              proxy_read_timeout 86400;
              proxy_send_timeout 86400;
        
              proxy_set_header Host $host;
              proxy_set_header X-Real-IP $remote_addr;
              proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
              proxy_set_header X-Forwarded-Proto $scheme;
            '';
          };
        };
        "proxy.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:8833";
          };
        };
        "pdf.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://unix:${config.services.anubis.instances.pdf.settings.BIND}";
          };
        };
        "seerr.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:5055";
            proxyWebsockets = true;
          };
        };
        "headscale.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:9988";
            proxyWebsockets = true;
          };
        };
        "immich.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:2283";
            proxyWebsockets = true;
          };
        };
        "ws.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          http2 = true;
          locations."/some-secret-path" = {
            proxyPass = "http://127.0.0.1:6666";
            proxyWebsockets = true;
          };
        };
        "deluge.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:8112";
            proxyWebsockets = true;
          };
        };
        "recyclarr.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:7982";
            proxyWebsockets = true;
          };
        };          
        "delugeflac.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:8113";
            proxyWebsockets = true;
          };
        };          
        "rss.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:9090";
            proxyWebsockets = true;
          };
        };
        "scrobble.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:9078";
            proxyWebsockets = true;
          };
        };
        "scrobble.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:9078";
            proxyWebsockets = true;
          };
        };
        "party.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:3923";
            proxyWebsockets = true;
          };
        };
        "party.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:3923";
            proxyWebsockets = true;
          };
        };
        "jellyfin.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:8096";
            proxyWebsockets = true;
          };
        };
        "irc.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:9000";
            proxyWebsockets = true;
          };
        };
        "jf.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:8096";
            proxyWebsockets = true;
          };
        };
        "linkwarden.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:3000";
            proxyWebsockets = true;
          };
        };
        "linkwarden.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:3000";
            proxyWebsockets = true;
          };
        };
        "komga.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:10060";
            proxyWebsockets = true;
          };
        };
        "manga.peanutbutter.quest" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://127.0.0.1:10060";
            proxyWebsockets = true;
          };
        };          
        "radarr.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:7878";
            proxyWebsockets = true;
          };
        };
        "sonarr.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:8989";
            proxyWebsockets = true;
          };
        };
        "prowlarr.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:9696";
            proxyWebsockets = true;
          };
        };
        "lidarr.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:8686";
            proxyWebsockets = true;
          };
        };
        "qb.server.org" = {
          forceSSL = true;
          sslCertificate = "/etc/ssl/local/server.org.pem";
          sslCertificateKey = "/etc/ssl/local/server.org-key.pem";
          locations."/" = {
            proxyPass = "http://127.0.0.1:8888";
            proxyWebsockets = true;
          };
        };
      };
    };
    services.anubis = {
      instances = {
        search = {
          enable = true;
          settings = {
            TARGET = "http://127.0.0.1:8080";
          };
        };
        pdf = {
          enable = true;
          settings = {
            TARGET = "http://127.0.0.1:8877";
          };
        };
      };
    };
    users.users.nginx.extraGroups = [
      config.users.groups.anubis.name
    ];
    security.acme = {
      defaults.email = "clovertight@gmail.com";
      acceptTerms = true;
    };

    systemd.services.nginx.serviceConfig.ProtectHome = false;
  };
}
