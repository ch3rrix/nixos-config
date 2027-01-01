{ inputs, ... }: {
  flake.modules.nixos.wm_noctalia = { pkgs, ... }: {
    hm = {
      imports = [ inputs.noctalia.homeModules.default ];

      programs.noctalia = {
        enable = true;
        settings = ./config.toml;
      };
    };

    services.gnome = {
      gnome-keyring.enable = true;
      gcr-ssh-agent.enable = false;
    };

    environment.systemPackages = [ pkgs.adw-gtk3 ];
  };
}
