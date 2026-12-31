{
  flake.modules.nixos.programs_qbittorrent = { pkgs, ... }: {
    hj.packages = [ pkgs.qbittorrent ];
  };
}
