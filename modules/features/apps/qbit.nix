{
  self,
  inputs,
  moduleWithSystem,
  ...
}: {
  perSystem = {
    pkgs,
    ...
  }: {
    packages = {
      myQbittorrent = inputs.wrapper-modules.lib.wrapPackage {
        inherit pkgs;
        package = pkgs.qbittorrent-nox;
        flags = {
          "--confirm-legal-notice" = "";
          "--webui-port=3535" = "";
          "-d" = "";
        };
      };
    };
  };
}
