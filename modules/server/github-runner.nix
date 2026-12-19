{
  config,
  lib,
  pkgs-unstable,
  ...
}: let
  cfg = config.xanterella.github-runner;
in {
    config = lib.mkIf (cfg != { }) {
      age = {
        secrets = {
          github-runner-token = {
            file = ./../agenix/github-runner.age;
          };
        };
      };
      services = {
        github-runners = lib.mapAttrs (runnerName: runnerCfg: {
            enable = true;
            extraLabels = runnerCfg.labels;
            extraPackages = with pkgs-unstable; [
              git
              nodejs
              bash
            ];
            group = "github-runner";
            name = "${config.networking.hostName}-${runnerName}";
            nodeRuntimes = [
              "node24"
            ];
            package = pkgs-unstable.github-runner;
            replace = true;
            tokenFile = config.age.secrets.github-runner-token.path;
            url = runnerCfg.url;
            user = "github-runner";
            workDir = "/mnt/server-data/github-runner/default_builder";
          }) cfg;
      };
      systemd = {
        tmpfiles = {
          rules = [
            "d /mnt/server-data/github-runner/default_builder 0755 github-runner github-runner -"
          ];
        };
      };
      users.groups.github-runner = { };
      users.users.github-runner = {
        group = "github-runner";
        isSystemUser = true;
      };
    };
    options = {
      xanterella = {
        github-runner = lib.mkOption {
          default = { };
          type = lib.types.attrsOf (lib.types.submodule {
            options = {
              labels = lib.mkOption {
                default = [ ];
                type = lib.types.listOf lib.types.str;
              };
              url = lib.mkOption {
                type = lib.types.str;
              };
            };
          });
        };
      };
    };
  }