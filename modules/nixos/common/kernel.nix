_: {
  flake.modules.nixos.common = { pkgs, lib, ... }: {
    boot.kernelPackages = lib.mkForce pkgs.linuxPackages_latest;
  };
}
