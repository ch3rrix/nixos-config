{ inputs, ... }:
{
  flake.modules.homeManager.sops =
    { config, pkgs, ... }:
    {
      imports = [ inputs.sops-nix.homeManagerModules.sops ];

      # Not in the flake: back it up separately, every secret depends on it.
      sops.age.keyFile = "${config.xdg.configHome}/sops/age/keys.txt";

      home.packages = with pkgs; [
        sops
        age
      ];
    };
}
