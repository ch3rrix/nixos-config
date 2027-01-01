{
  flake.modules.nixos.keyring = {
    services.oo7.enable = true;

    xdg.portal.config.common."org.freedesktop.impl.portal.Secret" = [ "oo7-portal" ];
  };
}
