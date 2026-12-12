{
  self,
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.zsh = moduleWithSystem ({
    config,
    pkgs,
    self',
    ...
  }: { 
      config = {
        nixpkgs.overlays = [
          (final: prev: {
            zsh = self'.packages.zsh;
          })
        ];
        programs.zsh = {
          enable = true;
          enableCompletion = true;
        };
        users.users.kin.shell = pkgs.zsh;
      };
  });
  perSystem =  {
    lib,
    pkgs,
    ...
  }: {
    packages.zsh = inputs.wrapper-modules.wrappers.zsh.wrap {
      inherit pkgs;
      zshAliases = {
        nrs = "nixos-rebuild switch --sudo --flake /home/kin/nixos/#$(hostname)";
        y = lib.getExe pkgs.yazi;
        ls = "${lib.getExe pkgs.lsd} -l";
        la = "${lib.getExe pkgs.lsd} -a";
        lla = "${lib.getExe pkgs.lsd} -la";
        lt = "${lib.getExe pkgs.lsd} --tree";
        server_rebuild = "nixos-rebuild switch --flake ~/nixos#server --target-host kin@peanutbutter.quest --build-host kin@peanutbutter.quest --sudo --ask-sudo-password"; 
      };
      zshrc.content = ''
        export TERM=xterm-256color
        export SSH_AUTH_SOCK=/home/kin/.bitwarden-ssh-agent.sock
        
        autoload -Uz vcs_info
        precmd() { vcs_info }
        setopt PROMPT_SUBST
        zstyle ':vcs_info:git:*' formats ' %F{214}(%b)%f'
        PROMPT='%F{142}%n%f@%F{108}%m%f %F{223}%~%f''${vcs_info_msg_0_} %(?.%F{142}.%F{167})%#%f '
        
        
        # This is for zsh to communicate with libvterm in emacs
        vterm_printf() {
          if [ -n "$TMUX" ] \
              && { [ "''${TERM%%-*}" = "tmux" ] \
                  || [ "''${TERM%%-*}" = "screen" ]; }; then
              # Tell tmux to pass the escape sequences through
              printf "\ePtmux;\e\e]%s\007\e\\" "$1"
          elif [ "''${TERM%%-*}" = "screen" ]; then
              # GNU screen (screen, screen-256color, screen-256color-bce)
              printf "\eP\e]%s\007\e\\" "$1"
          else
              printf "\e]%s\e\\" "$1"
          fi
        }
        
        vterm_prompt_end() {
            vterm_printf "51;A$(whoami)@$(hostname):$(pwd)"
        }
        setopt PROMPT_SUBST
        PROMPT=$PROMPT'%{$(vterm_prompt_end)%}' 
      '';
    };
  };
}
