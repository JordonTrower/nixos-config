# Server-related packages for tools like nvim, wget, curl, etc
{ pkgs, ... }:
with pkgs;
[
  neovim
  ripgrep
  fd
  tree

  wget
  curl

  btop

  git

  yazi

]
