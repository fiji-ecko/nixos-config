{ config, settings, ... }:

{
  services.postgresql = {
    enable = true;
    enableTCPIP = true;
    ensureDatabases = [ "tty_finance" ];
    ensureUsers = [
      { name = settings.user; }
    ];
  };

  # `ensureDBOwnership` in nixpkgs only transfers the database matching the
  # role name, while our database is called `tty_finance`. Do it idempotently
  # after the module's setup unit has created the database and the role.
  systemd.services.postgresql-ensure-tty-finance-owner = {
    wantedBy = [ "multi-user.target" ];
    after = [ "postgresql-setup.service" ];
    requires = [ "postgresql-setup.service" ];
    path = [ config.services.postgresql.finalPackage ];
    environment.PGPORT = toString config.services.postgresql.settings.port;
    serviceConfig = {
      Type = "oneshot";
      User = "postgres";
      Group = "postgres";
      RemainAfterExit = true;
    };
    script = ''
      psql -d postgres -v ON_ERROR_STOP=1 -c \
        'ALTER DATABASE "tty_finance" OWNER TO "${settings.user}";'
    '';
  };
}
