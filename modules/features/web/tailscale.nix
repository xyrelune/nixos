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
  };
}
