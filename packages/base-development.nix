{
  pkgs,
  ...
}:

{

  environment.systemPackages = with pkgs; [
    vim
    lazygit
    neovim
    kitty
    ghostty
    tmux
    git
    ripgrep
    #languages
    lua
    clang
    # language servers / prettiers
    stylua
    nixd
    nixfmt
    # New formatters
    shfmt
    jsonfmt
  ];
  programs.nix-ld.enable = true;
}
