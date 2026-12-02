{
  config,
  pkgs,
  lib,
  pkgs-bleeding,
  ...
}: {
  config = lib.mkIf config.xanterella.codex.enable {
    environment = {
      systemPackages = with pkgs-bleeding; [
        codex
      ];
    };
  };
  options = {
    xanterella = {
      codex = {
        enable = lib.mkEnableOption "Aktiviert codex";
      };
    };
  };
}