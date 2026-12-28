# Server-related packages for tools like nvim, wget, curl, etc
{ pkgs, ... }: {
  imports = [
    ../packages/base-development.nix
  ];
  environment.systemPackages = with pkgs; [
    neovim
    ripgrep
    fd
    tree

    wget
    curl

    btop

    git

    yazi

  ];
}
