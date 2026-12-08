{ inputs, user, theme, themeMode, homeStateVersion, ... }: {
  imports = [ inputs.home-manager.nixosModules.default ];

  home-manager = {
    backupFileExtension = "backup";
    useGlobalPkgs = true;
    useUserPackages = true;

    extraSpecialArgs = {
      inherit inputs user theme themeMode homeStateVersion;
    };

    users.${user} = {
      home.stateVersion = homeStateVersion;
      imports = [ ../home-manager/home.nix ];
    };
  };
}
