{ self, ... }: {
  flake.nixosConfigurations = self.lib.mkNixos "xenia" { };

  flake.modules.nixos.host_xenia = {
    imports = with self.modules.nixos; [
      wm_umbriel
      games
      hardware_battery
      hardware_bluetooth
      hardware_zram
    ];

    networking.networkmanager.wifi.backend = "iwd";
  };
}
