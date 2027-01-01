{
  flake.modules.nixos.zram = {
    zramSwap = {
      enable = true;
      algorithm = "zstd";
      memoryPercent = 200;
      priority = 100;
    };
    services.zram-generator.settings.zram0.zram-resident-limit = "ram / 2";

    boot.kernel.sysctl = {
      "vm.swappiness" = 200;
      "vm.page-cluster" = 0;
    };

    systemd.tmpfiles.rules = [ "w /sys/kernel/mm/lru_gen/min_ttl_ms - - - - 1000" ];
  };
}
