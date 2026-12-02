{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.navidrome = {
    pkgs,
    ...
  }: {    
    services.navidrome = {
      enable = true;
      user = "media";
      group = "media";
      withPlugins = p: [
        p.discord-rich-presence
        p.apple-music
      ];
      settings = {
        MusicFolder = "/mnt/multimedia/flac-music";
        Plugins = {
          Enabled = true;
        };
        Agents = "apple-music,deezer,lastfm";
        ListenBrainz.BaseURL = "http://127.0.0.1:9078/1/";
        Address = "0.0.0.0";
      };
    };
    systemd.services.navidrome.serviceConfig.BindReadOnlyPaths = [
      "/mnt/multimedia/flac-music"
    ];
  };
}
