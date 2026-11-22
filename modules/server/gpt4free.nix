{
  config,
  pkgs,
  lib,
  ...
}: let
  cfg = config.xanterella.gpt4free;
  nodeCfg = config.xanterella.cluster-node;
in {
  options = {
    xanterella = {
      gpt4free = {
        enable = lib.mkEnableOption "Aktiviert gpt4free";
        domain = lib.mkOption {
          type = lib.types.str;
          default = "${nodeCfg.domain}";
        };
      };
    };
  };

  config = lib.mkIf (cfg.enable && nodeCfg.enable) {
    virtualisation = {
      oci-containers = {
        backend = "podman";
        containers = {
          gtp4free = {
            image = "ghcr.io/hlohaus789/g4f:latest";
            ports = [
              "0.0.0.0:8070:8080"
              "0.0.0.0:8071:1337"
              "0.0.0.0:8072:7900"
            ];
            shm_size = "4gb";
            volumes = [
              "/mnt/server-data/gpt4free/cookies:/app/har_and_cookies"
              "/mnt/server-data/gtp4free/media:/app/generated_media"
            ];
          };
        };
      };
    };
    systemd = {
      tmpfiles = {
        rules = [
          "d /mnt/server-data/gtp4free 0755 root root -"
          "d /mnt/server-data/gtp4free/cookies 0755 root root -"
          "d /mnt/server-data/gtp4free/media 0755 root root -"
        ];
      };
    };
  };
}
