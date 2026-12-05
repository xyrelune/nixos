{
  ...
}: {
  flake.nixosModules.tailscale = {
    pkgs,
    ...
  }: {
    services.tailscale = {
      enable = true;
      useRoutingFeatures = "both";
    };
    services.tailscale.interfaceName = "userspace-networking"; # Tailscale Exit Nodes expect a powerful modern CPU, this could hammer your CPU with enough traffic!
    services.networkd-dispatcher = {
      enable = true;
      rules."50-tailscale" = {
        onState = ["routable"];
        script = ''
        "NETDEV="$(ip -o route get 8.8.8.8 | cut -f 5 -d " ")" "${pkgs.ethtool}/sbin/ethtool" -K "$NETDEV" rx-udp-gro-forwarding on rx-gro-list off"
      '';
      };
    };
    environment.systemPackages = with pkgs; [
      ethtool
      networkd-dispatcher
    ];
  };
}
