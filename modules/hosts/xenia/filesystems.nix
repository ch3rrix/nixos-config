{
  configurations.nixos.xenia.module = {
    fileSystems = {
      "/" = {
        device = "/dev/disk/by-uuid/64c82f55-7f2d-42a9-bff7-39c1cc8b399f";
        fsType = "btrfs";
      };
      "/home" = {
        device = "/dev/disk/by-uuid/64c82f55-7f2d-42a9-bff7-39c1cc8b399f";
        fsType = "btrfs";
        options = [ "subvol=home" ];
      };
      "/nix" = {
        device = "/dev/disk/by-uuid/64c82f55-7f2d-42a9-bff7-39c1cc8b399f";
        fsType = "btrfs";
        options = [ "subvol=nix" ];
      };
      "/boot" = {
        device = "/dev/disk/by-uuid/3C0D-9862";
        fsType = "vfat";
        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };
    };

    swapDevices = [ ];
  };
}
