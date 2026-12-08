{
  self,
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.tinyproxysecrets = {
    config,
    ...
  }: {
    sops.secrets = {
      "tinyproxy/server/password" = {
        owner = "tinyproxy";
        group = "tinyproxy";
      };
    };
    sops.templates."tinyproxy/server.conf" = {
      content = ''
        Port 8833
        BasicAuth kin ${config.sops.placeholder."tinyproxy/server/password"}
      '';
      owner = "tinyproxy";
      group = "tinyproxy";
    };
  };
  flake.nixosModules.tinyproxy = moduleWithSystem ({
    self',
    ...
  }: {
    services.tinyproxy = {
      enable = true;
      package = self'.packages.tinyproxy;
    };
  });
  perSystem = {
    config,
    pkgs,
    ...
  }: {
    packages = {
      tinyproxy = inputs.wrapper-modules.lib.wrapPackage {
        inherit pkgs;
        package = pkgs.tinyproxy;
        flags = {
          "-c" = "/run/secrets/rendered/tinyproxy/secret.conf";
        };
      };
    };
  };
}
