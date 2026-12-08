{
  services.postgresql = {
    enable = true;
    enableTCPIP = true; 
    ensureDatabases = [ "tty_finance" ];
    ensureUsers = [
      { name = "fiji-ecko"; }
    ];
  };
}
