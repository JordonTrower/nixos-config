{ ... }:
{
  boot.supportedFilesystems = [ "nfs" ];
  fileSystems = {
    "/mnt/mnemosyne/media" = {
      device = "192.168.199.25:/mnt/Mnemosyne/plex";
      fsType = "nfs";
      options = [
        "x-systemd.automount"
        "noauto"
        "x-systemd.idle-timeout=600"
      ];
    };
  };
}
