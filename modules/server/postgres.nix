{
  config,
  pkgs,
  lib,
  ...
}: {
  config = lib.mkIf config.xanterella.postgres.enable {
    services.postgresql = {
      enable = true;
      ensureDatabases = [
        "atticd"
        "matrix-synapse"
        "mautrix-whatsapp"
        "mautrix-discord"
      ];
      ensureUsers = [
        {
          ensureDBOwnership = true;
          name = "atticd";
        }
        {
          ensureDBOwnership = true;
          name = "matrix-synapse";
        }
        {
          ensureDBOwnership = true;
          name = "mautrix-whatsapp";
        }
        {
          ensureDBOwnership = true;
          name = "mautrix-discord";
        }
      ];
      package = pkgs.postgresql_17;
    };
  };
  options = {
    xanterella = {
      postgres = {
        enable = lib.mkEnableOption "Aktiviert postgres";
      };
    };
  };
}