{
  flake.modules.homeManager.git = {
    programs.git = {
      enable = true;
      lfs.enable = true;

      ignores = [
        ".idea/"
        "*.iml"
        "*.iws"
        "*.ipr"
        ".vscode/*"
        "*~"
        "#*#"
        ".#*"
        "*.swp"
        "*.swo"
        "*.swn"
        ".project"
        ".classpath"
        ".settings/"
      ];

      settings = {
        advice.skippedCherryPicks = false;
        branch.sort = "-committerdate";
        core.fsmonitor = true;
        core.untrackedCache = true;
        diff.algorithm = "histogram";
        diff.colorMoved = "default";
        diff.renames = true;
        fetch.prune = true;
        help.autocorrect = 10;
        init.defaultBranch = "master";
        merge.conflictStyle = "diff3";
        protocol.version = 2;
        pull.rebase = true;
        push.autoSetupRemote = true;
        push.default = "simple";
        rebase.autoStash = true;
        rebase.updateRefs = true;
        rerere.enabled = true;
        url."git@github.com:" = {
          insteadOf = "gh:";
          pushInsteadOf = "https://github.com/";
        };
      };
    };

    programs.lazygit.enable = true;
  };
}
