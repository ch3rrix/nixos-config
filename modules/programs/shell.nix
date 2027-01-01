{
  flake.modules.homeManager.shell = {
    programs = {
      ripgrep.enable = true;
      fzf.enable = true;
      yazi.enable = true;
      fd.enable = true;
      eza.enable = true;
    };
  };
}
