{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.zsh = {
    enable = true;
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake ~/configs/nixos-config/";
      nrsu = "sudo nixos-rebuild switch --flake ~/configs/nixos-config/ --upgrade";
      nfu = "sudo nix flake update --flake ~/configs/nixos-config/";
      dcpr = "docker compose up -d --pull always";
    };
    oh-my-zsh = {
      enable = true;
      plugins = [
        "tmux"
        "sudo"
        "docker"
        "docker-compose"
        "fzf"
        "gitfast"
        "nvm"
        "npm"
        "rust"
        "ssh"
        "ssh-agent"
        "thefuck"
        "zoxide"
        "zsh-autosuggestions"
        "zsh-syntax-highlighting"
        "rbw"

      ];
    };
    profileExtra = ''
      ZSH_TMUX_AUTOSTART=true
      export UV_PYTHON="/run/current-system/sw/bin/python"
      # Set yazi default editor to nvim
      export EDITOR=="nvim"
      export PATH="$HOME/.cargo/bin:$PATH"
    '';
  };
}
