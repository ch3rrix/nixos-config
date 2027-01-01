{ config, ... }:
{
  flake.modules.nixos.base = {
    programs.nh = {
      enable = true;
      flake = "/home/${config.meta.owner.username}/Projects/nixos-configuration";
      clean = {
        enable = true;
        dates = "daily";
        extraArgs = "--keep-since 7d --optimise";
      };
    };
  };
}
