{
  flake.modules.nixos.programs_qbittorrent = { pkgs, ... }: {
    hm.home.packages = [ pkgs.qbittorrent ];
  };
}
