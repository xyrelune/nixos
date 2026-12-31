{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.bash = {
    lib,
    pkgs,
    ...
  }: {
    systemd.tmpfiles.rules = [
      "L+ /home/kin/.bashrc - - - - ${./bashrc}"
    ];
    programs.bash = {
      enable = true;
      enableLsColors = true;
      shellAliases = {
        nrs = "nixos-rebuild switch --sudo --flake /home/kin/nixos/#$(hostname)";
        y = lib.getExe pkgs.yazi;
        ls = "${lib.getExe pkgs.lsd} -l";
        la = "${lib.getExe pkgs.lsd} -a";
        lla = "${lib.getExe pkgs.lsd} -la";
        lt = "${lib.getExe pkgs.lsd} --tree";
        server_rebuild = "nixos-rebuild switch --flake ~/nixos#server --target-host kin@peanutbutter.quest --build-host kin@peanutbutter.quest --sudo --ask-sudo-password"; 
      };
    };
  };
}
