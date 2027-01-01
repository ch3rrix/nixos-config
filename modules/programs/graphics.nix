{
  flake.modules.homeManager.graphics =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        krita
        gimp
        inkscape
        blender
      ];
    };
}
