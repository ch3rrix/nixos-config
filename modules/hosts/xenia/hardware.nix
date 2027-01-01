{ inputs, ... }: {
  flake.modules.nixos.host_xenia = {
    imports = [ inputs.nixos-hardware.nixosModules.lenovo-thinkpad-t14-amd-gen2 ];

    hardware.facter.reportPath = ./facter.json;
    # NetworkManager handles DHCP; facter would start dhcpcd next to it.
    hardware.facter.detected.dhcp.enable = false;
    hardware.enableAllFirmware = true;

    # Not covered by facter: booting from USB or SD, and Thunderbolt.
    boot.initrd.availableKernelModules = [
      "sdhci_pci"
      "thunderbolt"
      "usb_storage"
      "sd_mod"
    ];
  };
}
