{
  config,
  pkgs,
  lib,
  pkgs-bleeding,
  ...
}: {
  options = {
    xanterella = {
      codex = {
        enable = lib.mkEnableOption "Aktiviert codex";
      };
    };
  };

  config = lib.mkIf config.xanterella.codex.enable {
    environment = {
      systemPackages = with pkgs-bleeding; [
        codex
      ];
    };
  };
}
