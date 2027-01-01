{
  flake.modules.nixos.programs_cli = { pkgs, ... }: {
    hm.home.packages = with pkgs; [
      _7zz
      cava
      chafa
      chawan
      cloc
      fastfetch
      fd
      ffmpeg
      imagemagick
      jq
      pandoc
      poppler-utils
      ripgrep-all
      rsync
      tmux
      trash-cli
      wl-clipboard
    ];

    programs.zoxide.enable = true;
  };
}
