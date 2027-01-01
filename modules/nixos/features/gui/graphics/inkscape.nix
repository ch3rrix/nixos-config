{
  flake.modules.nixos.programs_graphics = { pkgs, ... }: {
    hm.home.packages = [ pkgs.inkscape ];
  };
}
