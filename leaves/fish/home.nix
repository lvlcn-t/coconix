{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.myFeatures.fish;
in
{
  config = lib.mkIf cfg.enable {
    programs.fish = {
      enable = true;
      shellAbbrs = {
        gcs = "git commit --signoff";
        gcsm = "git commit --signoff --message";
        gpf = "git push --force-with-lease --force-if-includes";
      };
      shellAliases = {
        ls = "eza";
        ll = "eza -lah --icons";
        neofetch = "fastfetch";
        markdownlint = "markdownlint-cli2";
        gt = "git town";
        gts = "git town sync";
        gtb = "git town branch";
        gtsw = "git town switch";
        ghc = "gh copilot";
      };
      interactiveShellInit = ''
        set -g fish_greeting
        bind tab complete-and-search
        bind ctrl-j forward-char
        bind ctrl-h backward-kill-path-component
      '';
      plugins = with pkgs.fishPlugins; [
        {
          name = "fzf-fish";
          src = fzf-fish.src;
        }
        {
          name = "plugin-git";
          src = plugin-git.src;
        }
        {
          name = "z";
          src = z.src;
        }
        {
          name = "bass";
          src = bass.src;
        }
        {
          name = "nvm";
          src = nvm.src;
        }
      ];
    };
  };
}
