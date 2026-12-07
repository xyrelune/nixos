{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.koito = {
    config,
    ...
  }: {        
    sops.secrets = {
      "koito/environmentFile" = {};
    };
    services.koito = {
      enable = true;
      environmenFile = config.sops.secrets."koito/environmentFile".path;
      environment.KOITO_BIND_ADDR = "0.0.0.0";
    };
  };
}
