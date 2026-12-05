{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.headscale = {
    pkgs,
    ...
  }: {
    services.headscale = {
      enable = true;
      port = 9988;
      address = "0.0.0.0";
      settings = {
        server_url = "https://headscale.peanutbutter.quest:443";
        ip_prefixes = [
          "100.64.0.0/10"
          "fd7a:115c:a1e0::/48"
        ];
        dns = {
          magic_dns = true;
          base_domain = "hn.cx";
          nameservers = {
            global = [
              "9.9.9.9"
            ];
            split = {
              "server.org" = [
                "192.168.0.1"
              ];
            };
          };
        };
        derp = {
          urls = [];
          server = {
            enabled = true;
            region_id = 999;
            stun_listen_addr = "0.0.0.0:3478";
            verify_clients = true;
            ipv4 = "49.207.176.214";
          };
        };
      };
    };
    services.tailscale = {
      enable = true;
      useRoutingFeatures = "server";
    };
  };
}
