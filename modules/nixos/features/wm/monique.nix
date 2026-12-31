{ inputs, ... }: {
  flake.modules.nixos.wm_niri = {
    imports = [ inputs.monique.nixosModules.default ];

    programs.monique.enable = true;
  };
}
