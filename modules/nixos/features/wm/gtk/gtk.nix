{ self, ... }: {
  flake.modules.nixos.wm = { pkgs, lib, ... }: {
    # Without a theme or extraCss, home-manager leaves gtk.css alone, so Noctalia can write it.
    hm.gtk = {
      enable = true;
      gtk2.enable = false;
      iconTheme = {
        name = "MoreWaita";
        package = pkgs.morewaita-icon-theme;
      };
      gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
      gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
    };

    programs.dconf = {
      enable = lib.mkDefault true;
      profiles.user.databases = [
        {
          lockAll = false;
          settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
        }
      ];
    };
  };

  flake.modules.nixos.wm_niri =
    let
      css = import ./_theme.nix { inherit self; };
    in
    {
      hm.gtk = {
        gtk3.extraCss = css;
        gtk4.extraCss = css;
      };
    };
}
