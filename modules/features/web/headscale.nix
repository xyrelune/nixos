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
          override_local_dns = false;
          magic_dns = false;
        };
      };
    };
    services.tailscale = {
      enable = true;
    };
  };
}
