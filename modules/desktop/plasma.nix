{
  flake.modules.nixos.desktop-plasma =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    lib.mkMerge [
      {
        services = {
          xserver = {
            enable = true;
            xkb.layout = "us,ru";
            xkb.options = "grp:caps_toggle";
          };
          displayManager.sddm.enable = true;
          desktopManager.plasma6.enable = true;
        };

        environment.plasma6.excludePackages = with pkgs.kdePackages; [
          discover
          kate
          okular
        ];

        programs.kde-pim.enable = false;
      }

      (lib.mkIf config.services.oo7.enable {
        security.pam.services = {
          login.kwallet.enable = lib.mkForce false;
          kde.kwallet.enable = lib.mkForce false;
        };

        environment.etc."xdg/kwalletrc".text = lib.generators.toINI { } {
          KSecretD.Enabled = false;
          Migration.MigrateTo3rdParty = true;
        };

        xdg.portal.config.kde = {
          default = [ "kde" ];
          "org.freedesktop.impl.portal.Settings" = [
            "kde"
            "gtk"
          ];
          "org.freedesktop.impl.portal.Notification" = [ "plasmanotify" ];
          "org.freedesktop.impl.portal.Secret" = [ "oo7-portal" ];
        };
      })
    ];
}
