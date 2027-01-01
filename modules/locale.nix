{
  flake.modules.nixos.base =
    { lib, ... }:
    {
      time.timeZone = lib.mkDefault "Asia/Yerevan";
      i18n.defaultLocale = "en_US.UTF-8";
    };
}
