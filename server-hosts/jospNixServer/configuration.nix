{ config, pkgs, ... }:
{
  imports = [
    ./nginx-server.nix
  ];

  users.users.josp = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "docker"
      "nginx"
    ];
    packages = with pkgs; [ tree ];
  };

  # System packages
  environment.systemPackages = with pkgs; [
    docker
    docker-compose
  ];

}
