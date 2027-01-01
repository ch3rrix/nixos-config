{ config, ... }:
let
  inherit (config.flake.modules) homeManager;
in
{
  meta.owner.username = "ch3rrix";

  flake.modules.nixos.ch3rrix = {
    users.users.ch3rrix = {
      isNormalUser = true;
      description = "ch3rrix";
      extraGroups = [ "wheel" ];
    };

    home-manager.users.ch3rrix.imports = [ homeManager.ch3rrix ];
  };

  flake.modules.homeManager.ch3rrix =
    { config, pkgs, ... }:
    {
      imports = with homeManager; [
        git
        neovim
        social
        graphics
        office
        shell
      ];

      programs.git.settings.user = {
        name = "Ruslan Rakshinsky";
        email = "ch3rrix.dev@gmail.com";
      };

      home.packages = with pkgs; [
        google-chrome
        claude-code
      ];

      xdg.userDirs = {
        enable = true;
        createDirectories = true;
        publicShare = null;
        templates = null;
        extraConfig.PROJECTS = "${config.home.homeDirectory}/Projects";
      };

      home.stateVersion = "26.11";
    };
}
