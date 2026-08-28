{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.tmux.enable {
    programs.tmux = {
      enable = true;
      prefix = "C-a";
      baseIndex = 1;
      clock24 = true;
      escapeTime = 1;
      focusEvents = true;
      keyMode = "vi";
      mouse = true;
      terminal = "tmux-256color";
      extraConfig = builtins.readFile ./tmux.conf;
    };
  };
}
