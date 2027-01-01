{
  flake.modules.nixos.systemd-boot = {
    boot.loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 20;
        memtest86.enable = true;
      };
      efi.canTouchEfiVariables = true;
    };
  };
}
