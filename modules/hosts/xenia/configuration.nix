{ config, inputs, ... }:
{
  configurations.nixos.xenia.module =
    { pkgs, ... }:
    {
      imports =
        (with config.flake.modules.nixos; [
          base
          desktop
          laptop
          zram
          systemd-boot
          ch3rrix
        ])
        ++ [ inputs.nixos-hardware.nixosModules.lenovo-thinkpad-t14-amd-gen2 ];

      hardware.facter.reportPath = ./facter.json;
      hardware.enableAllFirmware = true;

      boot.initrd.availableKernelModules = [
        "sdhci_pci"
        "uas"
        "thunderbolt"
      ];

      boot.kernelPackages = pkgs.linuxPackages_latest;

      networking.networkmanager.wifi.backend = "iwd";

      system.stateVersion = "26.11";
    };
}
