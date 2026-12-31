{ inputs, ... }: {
  flake.modules.nixos.wm_noctalia = { pkgs, ... }: {
    imports = [ inputs.noctalia.nixosModules.default ];

    programs.noctalia.enable = true;

    # Changes made in Noctalia's settings window go to ~/.local/state/noctalia
    # and take precedence over this file.
    hj.xdg.config.files."noctalia/config.toml".source = ./config.toml;

    # Noctalia keeps its secrets in the Secret Service.
    services.gnome = {
      gnome-keyring.enable = true;
      gcr-ssh-agent.enable = false;
    };

    # GTK 3 theme that the gtk3 template recolours.
    environment.systemPackages = [ pkgs.adw-gtk3 ];
  };
}
