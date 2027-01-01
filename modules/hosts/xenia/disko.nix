{ inputs, ... }:
{
  configurations.nixos.xenia.module = {
    imports = [ inputs.disko.nixosModules.disko ];

    disko.devices.disk.main = {
      type = "disk";
      device = "/dev/disk/by-id/nvme-SKHynix_HFS512GDE9X081N_FYB3N054214803S4P";
      content = {
        type = "gpt";
        partitions = {
          ESP = {
            label = "EFI";
            size = "1G";
            type = "EF00";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
              mountOptions = [
                "fmask=0077"
                "dmask=0077"
              ];
            };
          };
          root = {
            label = "root";
            size = "100%";
            content = {
              type = "btrfs";
              extraArgs = [
                "-f"
                "-L"
                "root"
              ];
              mountpoint = "/";
              subvolumes = {
                home.mountpoint = "/home";
                nix.mountpoint = "/nix";
              };
            };
          };
        };
      };
    };
  };
}
