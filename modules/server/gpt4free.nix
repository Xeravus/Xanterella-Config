{
  config,
  pkgs,
  lib,
  ...
}: let
  cfg = config.xanterella.gpt4free;
  nodeCfg = config.xanterella.cluster-node;
in {
    config = lib.mkIf (cfg.enable && nodeCfg.enable) {
      systemd = {
        tmpfiles = {
          rules = [
            "d /mnt/server-data/gpt4free 0755 root root -"
            "d /mnt/server-data/gpt4free/cookies 0755 root root -"
            "d /mnt/server-data/gpt4free/media 0755 root root -"
          ];
        };
      };
      virtualisation = {
        oci-containers = {
          backend = "podman";
          containers = {
            gpt4free = {
              image = "docker.io/hlohaus789/g4f:latest";
              ports = [
                "0.0.0.0:8070:8080"
                "0.0.0.0:8071:1337"
                "0.0.0.0:8072:7900"
              ];
              volumes = [
                "/mnt/server-data/gpt4free/cookies:/app/har_and_cookies"
                "/mnt/server-data/gpt4free/media:/app/generated_media"
              ];
            };
          };
        };
      };
    };
    options = {
      xanterella = {
        gpt4free = {
          domain = lib.mkOption {
            default = "${nodeCfg.domain}";
            type = lib.types.str;
          };
          enable = lib.mkEnableOption "Aktiviert gpt4free";
        };
      };
    };
  }