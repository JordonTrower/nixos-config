{
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    lshw
    unzip
    p7zip
    yazi
    localsend

    openssl
    dust
    bat

    #zsh stuff
    zsh
    tmux
    fzf
    pay-respects
    zoxide
    rbw
    zsh-autocomplete
    zsh-autosuggestions
  ];

}
