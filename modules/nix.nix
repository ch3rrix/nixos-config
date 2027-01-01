{
  flake.modules.nixos.base = {
    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        trusted-users = [
          "root"
          "@wheel"
        ];
      };
      channel.enable = false;
    };

    nixpkgs.config.allowUnfree = true;

    programs.git.enable = true;

    documentation.nixos.enable = false;
  };
}
