{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.templates = {
    config,
    lib,
    ...
  }: {
    sops.secrets."rescrobbled/token" = {};

    # Rescrobbled
    sops.templates."rescrobbled_config.toml" = {
      path = "/home/kin/.config/rescrobbled/config.toml";
      owner = "kin";
      mode = "0400";
      content = ''            
        [[listenbrainz]]
        url = "https://scrobble.peanutbutter.quest/1/"
        token = "${config.sops.placeholder."rescrobbled/token"}"
      '';
    };
  };
}
