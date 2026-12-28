{
  lib,
  pkgs,
  inputs,
  ...
}:

{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "discord"
      "steam"
      "steam-unwrapped"
      "nvidia-x11"
      "nvidia-settings"
      "nvidia-persistenced"
      "spotify"
      "vintagestory"
      "ventoy"
    ];

  nixpkgs.config.permittedInsecurePackages = [
    "ventoy-1.1.12"
    "electron-39.8.10"
  ];

  programs.steam.enable = true;
  environment.systemPackages = with pkgs; [
    discord
    bitwarden-desktop
    floorp-bin
    firefox
    lact
    audacity
    inputs.hyprland-contrib.packages.${pkgs.system}.grimblast
    wl-clipboard
    spotify
    pavucontrol
    fuzzel
    ventoy-full
    #games
    wine
    bolt-launcher
    winetricks
    protontricks
    lutris
    vintagestory
    prismlauncher
    xivlauncher
    mudlet

    kdePackages.kdenlive
    kdePackages.dolphin
    kdePackages.kcalc

    appimage-run

  ];

}
