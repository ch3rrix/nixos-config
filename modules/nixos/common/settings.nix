{
  flake.modules.nixos.common =
    { config, lib, ... }:
    let
      inherit (config.custom.constants) host;
    in
    {
      networking = {
        networkmanager.enable = true;
        hostName = host;
      };

      security.polkit.enable = true;

      console.keyMap = "us";

      time.timeZone = "Europe/Moscow";

      i18n = {
        defaultLocale = "en_US.UTF-8";
        extraLocaleSettings = {
          LC_ADDRESS = "en_US.UTF-8";
          LC_IDENTIFICATION = "en_US.UTF-8";
          LC_MEASUREMENT = "en_US.UTF-8";
          LC_MONETARY = "en_US.UTF-8";
          LC_NAME = "en_US.UTF-8";
          LC_NUMERIC = "en_US.UTF-8";
          LC_PAPER = "en_US.UTF-8";
          LC_TELEPHONE = "en_US.UTF-8";
          LC_TIME = "en_US.UTF-8";
        };
      };

      system.stateVersion = lib.mkForce "26.05";
    };
}
