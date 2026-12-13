{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.immich = {
    pkgs,
    config,
    ...
  }: {
    services.immich = {
      enable = true;
      host = "0.0.0.0";
      mediaLocation = "/mnt/multimedia/photos";
      # user = "media";
      # group = "media";
    };
  };
}
