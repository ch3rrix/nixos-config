{ config, ... }:
{
  flake.modules.nixos.desktop = {
    networking.networkmanager.enable = true;

    # facter may start dhcpcd on every interface
    hardware.facter.detected.dhcp.enable = false;

    users.users.${config.meta.owner.username}.extraGroups = [ "networkmanager" ];
  };
}
