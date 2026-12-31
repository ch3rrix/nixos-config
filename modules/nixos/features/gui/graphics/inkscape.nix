{
  flake.modules.nixos.programs_graphics = { pkgs, ... }: {
    hj.packages = [ pkgs.inkscape ];
  };
}
