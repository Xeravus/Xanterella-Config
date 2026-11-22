{
  config,
  pkgs,
  lib,
  ...
}: {
  options = {
    xanterella = {
      postgres = {
        enable = lib.mkEnableOption "Aktiviert postgres";
      };
    };
  };

  config = lib.mkIf config.xanterella.postgres.enable {
    services.postgresql = {
      enable = true;
      package = pkgs.postgresql_17;
      ensureDatabases = [
        "atticd"
        "matrix-synapse"
        "mautrix-whatsapp"
        "mautrix-discord"
      ];
      ensureUsers = [
        {
          name = "atticd";
          ensureDBOwnership = true;
        }
        {
          name = "matrix-synapse";
          ensureDBOwnership = true;
        }
        {
          name = "mautrix-whatsapp";
          ensureDBOwnership = true;
        }
        {
          name = "mautrix-discord";
          ensureDBOwnership = true;
        }
      ];
    };
  };
}
