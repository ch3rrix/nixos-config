{
  flake.modules.nixos.desktop = {
    services = {
      xserver = {
        enable = true;
        xkb.layout = "us,ru";
        xkb.options = "grp:caps_toggle";
      };
      displayManager.sddm.enable = true;
      desktopManager.plasma6.enable = true;
    };
  };

  flake.modules.homeManager.desktop =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.kdePackages.kate ];
    };
}
