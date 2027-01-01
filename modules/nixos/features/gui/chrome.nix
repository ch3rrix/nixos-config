{
  flake.modules.nixos.programs_chrome = { pkgs, ... }: {
    hm.home.packages = [ pkgs.google-chrome ];
  };
}
