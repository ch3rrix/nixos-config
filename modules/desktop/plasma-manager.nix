{ config, inputs, ... }:
{
  flake.modules.nixos.desktop-plasma.home-manager.sharedModules = [
    config.flake.modules.homeManager.desktop-plasma
  ];

  flake.modules.homeManager.desktop-plasma = {
    imports = [ inputs.plasma-manager.homeModules.plasma-manager ];

    programs.plasma = {
      enable = true;

      kwin = {
        virtualDesktops = {
          number = 2;
          rows = 1;
        };
        effects.wobblyWindows.enable = true;
      };

      configFile = {
        kdeglobals.General = {
          accentColorFromWallpaper = true;
          BrowserApplication = "google-chrome.desktop";
        };
        kdeglobals.KDE.AnimationDurationFactor = 0.75;

        kwinrc."org.kde.kdecoration2" = {
          ButtonsOnLeft = "XIA";
          ButtonsOnRight = "EHSM";
        };

        kcminputrc."Libinput/2/7/SynPS\\/2 Synaptics TouchPad".NaturalScroll = true;

        dolphinrc."KFileDialog Settings" = {
          "Places Icons Auto-resize" = false;
          "Places Icons Static Size" = 22;
        };
      };
    };
  };
}
