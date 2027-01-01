{ inputs, ... }:
let
  inherit (inputs.nixpkgs) lib;

  # The live ISO's own /etc/nixos describes the ISO, so only /mnt counts there.
  dir = if builtins.pathExists /iso then /mnt/etc/nixos else /etc/nixos;
  configuration = dir + "/configuration.nix";
  hardware = dir + "/hardware-configuration.nix";

  # These paths are only visible with --impure, which disko-install always uses.
  found = builtins.pathExists configuration && builtins.pathExists hardware;
in
{
  flake.modules.nixos.common = lib.optionalAttrs found {
    # Replaced below by a copy without the filesystems, which disko defines.
    disabledModules = [ (toString hardware) ];

    imports = builtins.trace "using generated config from ${toString dir}" [
      configuration
      (
        {
          config,
          lib,
          pkgs,
          modulesPath,
          ...
        }@args:
        removeAttrs (import hardware args) [
          "fileSystems"
          "swapDevices"
        ]
      )
    ];
  };
}
