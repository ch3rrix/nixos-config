{ inputs, ... }: {
  flake.modules.nixos.common =
    { config, ... }:
    let
      inherit (config.custom.constants) user;
    in
    {
      imports = [
        inputs.home-manager.nixosModules.home-manager
        (inputs.nixpkgs.lib.mkAliasOptionModule
          [ "hm" ]
          [
            "home-manager"
            "users"
            user
          ]
        )
      ];

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "hm-backup";
        overwriteBackup = true;
      };

      hm.home.stateVersion = config.system.stateVersion;
    };
}
