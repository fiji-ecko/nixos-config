{ inputs, settings, homeStateVersion, ... }: {
  imports = [ inputs.home-manager.nixosModules.default ];

  home-manager = {
    backupFileExtension = "backup";
    useGlobalPkgs = true;
    useUserPackages = true;

    extraSpecialArgs = {
      inherit inputs settings homeStateVersion;
    };

    users.${settings.user} = {
      home.stateVersion = homeStateVersion;
      imports = [ ../home-manager/home.nix ];
    };
  };
}
