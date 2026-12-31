{
  flake.modules.nixos.programs_chrome = { pkgs, ... }: {
    hj.packages = [ pkgs.google-chrome ];
  };
}
