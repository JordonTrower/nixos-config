{ config, pkgs, ... }:
{

  users.users.josp = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "docker"
    ];
    packages = with pkgs; [ tree ];
  };

  boot.loader.systemd-boot.enable = true;

  # Basic server configuration
  users.users.josp.shell = pkgs.zsh;
  programs.zsh.enable = true;

  # Networking
  networking.networkmanager.enable = true;

  # Timezone
  time.timeZone = "America/Detroit";

  # Nix settings
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.settings.auto-optimise-store = true;

  # Logging
  services.logrotate.enable = true;

  # Fail2ban for SSH protection
  networking.firewall.enable = true;
  services.fail2ban = {
    enable = true;
  };

  services.qemuGuest.enable = true;

  services.openssh.enable = true;
  # programs.ssh.startAgent = true;
  # State version
  system.stateVersion = "26.11";
}
