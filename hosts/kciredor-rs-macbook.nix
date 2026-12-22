# MacOS with home-manager for user kciredor, MacOS system is provisioned separately.
{ lib, ... }: {
  imports = [
    ../modules/home.nix
    ../modules/macos.nix
    ../modules/mail.nix
  ];

  home = {
    username = "kciredor";
    homeDirectory = "/Users/kciredor";
    stateVersion = "23.05";
  };

  home.shellAliases = {
    rebuild = "sudo darwin-rebuild switch --flake $HOME/eng/nix-config#macos && home-manager switch -b backup --flake $HOME/eng/nix-config#kciredor@rs-macbook";
    vinix   = "vim ~/eng/nix-config/flake.nix ~/eng/nix-config/hosts/kciredor-rs-macbook.nix ~/eng/nix-config/hosts/macos.nix ~/eng/nix-config/modules/macos.nix ~/eng/nix-config/modules/home.nix ~/eng/nix-config/modules/mail.nix";
  };

  programs.git = {
    settings = {
      user = {
        name = "Roderick Schaefer";
        email = "roderick@kciredor.com";
      };
    };
  };

  programs.jujutsu = {
    settings = {
      user = {
        name = "Roderick Schaefer";
        email = "roderick@kciredor.com";
      };
    };
  };

  programs.zsh.history.path = lib.mkForce "$HOME/.HOME/eng/dotfiles/zsh_history";

  programs.zsh.initContent = ''
    export SSH_AUTH_SOCK=~/.ssh/agent.sock
    ssh-add -l >/dev/null 2>&1 || (ssh-agent -a "$SSH_AUTH_SOCK" >/dev/null; ssh-add ~/.ssh/id_ecdsa >/dev/null 2>&1)
  '';
}
