{ pkgs, ... }: {

  imports = [
    ../../nfs-configs/plex.nix
  ];

  environment.systemPackages = with pkgs; [
    home-assistant-cli
    esphome
  ];

  services.vaultwarden = {
    enable = true;
    package = pkgs.vaultwarden-postgresql;
    backupDir = "/var/local/vaultwarden/backup";
    environmentFile = "/var/lib/vaultwarden/vaultwarden.env";
  };

  services.home-assistant = {
    enable = true;
    extraComponents = [
      "esphome"
      "wled"
      "zwave_js"
    ];
  };

  services.forgejo = {
    enable = true;
    database.type = "postgres";
    lfs.enable = true;
    repositoryRoot = "/mnt/mnemosyne/media/forgejo/repositories";
    settings = {
      server = {
        DOMAIN = "git.internal";
        ROOT_URL = "https://git.internal/";
        SSH_PORT = 22;
      };
      service.DISABLE_REGISTRATION = false;
      actions = {
        ENABLED = true;
        DEFAULT_ACTIONS_URL = "github";
      };
    };
  };
}
