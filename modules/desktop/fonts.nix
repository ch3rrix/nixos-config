{
  flake.modules.homeManager.desktop =
    { pkgs, ... }:
    {
      fonts.fontconfig.enable = true;

      home.packages = with pkgs; [
        iosevka
        nerd-fonts.iosevka
        nerd-fonts.symbols-only
        font-awesome_4
        font-awesome_5
      ];
    };
}
