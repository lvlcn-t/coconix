{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.git.enable {
    home.packages = with pkgs; [
      difftastic
      git-filter-repo
      git-town
      gitleaks
      lazygit
      pre-commit
    ];
    programs.git = {
      enable = true;
      lfs.enable = true;
      signing = {
        key = "~/.ssh/id_rsa.pub";
        signByDefault = true;
        format = "ssh";
      };
      settings = {
        alias = {
          diffd = "difftool --dir-diff";
          amend = "!~/.config/git/scripts/amend";
          prune-branches = "!~/.config/git/scripts/prune-branches";
        };
        init = {
          defaultBranch = "main";
          templateDir = "~/.config/git/templates";
        };
        format.signoff = true;
        push.autoSetupRemote = true;
        pull.rebase = true;
        rebase = {
          autoStash = true;
          updateRefs = true;
        };
        fetch.prune = true;
        rerere = {
          enabled = true;
          autoUpdate = true;
        };
        diff = {
          tool = "difft";
          colorMoved = "default";
        };
        difftool = {
          prompt = false;
          "difft" = {
            cmd = "difft --display=side-by-side \"$LOCAL\" \"$REMOTE\"";
            trustExitCode = true;
          };
        };
        merge.tool = "nvimdiff";
        mergetool = {
          prompt = true;
          "nvimdiff".cmd = "nvim -d \"$LOCAL\" \"$REMOTE\" \"$MERGED\" -c 'wincmd w' -c 'wincmd J'";
        };
      };
    };
    xdg.configFile = {
      "git/scripts/amend" = {
        executable = true;
        source = ./scripts/amend;
      };
      "git/scripts/prune-branches" = {
        executable = true;
        source = ./scripts/prune-branches;
      };
      "git/templates/hooks/pre-commit" = {
        executable = true;
        source = ./hooks/pre-commit;
      };
      "git/templates/hooks/prepare-commit-msg" = {
        executable = true;
        source = ./hooks/prepare-commit-msg;
      };
    };
  };
}
