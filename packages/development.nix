{
  pkgs,
  ...
}:

{

  imports = [
    ./base-development.nix
  ];

  environment.systemPackages = with pkgs; [
    godot
    uv
    python3
    #languages
    clang
    dotnet-sdk
    # language servers / prettiers
    prettierd
    typescript-language-server
    clang-tools
    rust-analyzer
    rustfmt
    csharp-ls
    lua-language-server
    # New formatters
    black
    isort
    # New LSP servers
    bash-language-server
  ];
  programs.nix-ld.enable = true;
}
