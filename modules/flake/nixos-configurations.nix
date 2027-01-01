{
  lib,
  config,
  inputs,
  ...
}:
{
  options.configurations.nixos = lib.mkOption {
    type = lib.types.lazyAttrsOf (
      lib.types.submodule {
        options.module = lib.mkOption {
          type = lib.types.deferredModule;
          description = "The NixOS module for this host. Several files may contribute to it.";
        };
      }
    );
    default = { };
    description = ''
      NixOS hosts. Each `configurations.nixos.<name>` becomes
      `nixosConfigurations.<name>`, with `networking.hostName` defaulting to `<name>`.
    '';
  };

  config = {
    flake.nixosConfigurations = lib.mapAttrs (
      name: host:
      inputs.nixpkgs.lib.nixosSystem {
        modules = [
          host.module
          { networking.hostName = lib.mkDefault name; }
        ];
      }
    ) config.configurations.nixos;

    perSystem =
      { system, ... }:
      let
        hosts = lib.filterAttrs (
          _: nixos: nixos.pkgs.stdenv.hostPlatform.system == system
        ) config.flake.nixosConfigurations;
      in
      {
        checks = lib.mapAttrs' (
          name: nixos: lib.nameValuePair "nixos-${name}" nixos.config.system.build.toplevel
        ) hosts;
      };
  };
}
