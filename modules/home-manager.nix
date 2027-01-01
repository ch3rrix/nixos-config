{ config, inputs, ... }:
let
  inherit (config.flake.modules) homeManager;
in
{
  flake.modules.nixos.base = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "hm-backup";
      overwriteBackup = true;
      sharedModules = [ homeManager.base ];
    };
  };

  flake.modules.nixos.desktop.home-manager.sharedModules = [ homeManager.desktop ];

  flake.modules.homeManager.base = {
    programs.bash.enable = true;
  };
}
