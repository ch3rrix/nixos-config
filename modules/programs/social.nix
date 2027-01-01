{
  flake.modules.homeManager.social =
    { pkgs, ... }:
    {
      programs.discord.enable = true;

      home.packages = with pkgs; [
        telegram-desktop
        kdePackages.tokodon
      ];
    };
}
