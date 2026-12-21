{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.ghostty.enable {
    xdg.configFile."ghostty/config".text = ''
      font-family = "FiraCode Nerd Font Mono"
      font-size = 12
      font-style = "Medium"
      command = direct:env -u TMUX ${lib.getExe' config.programs.tmux.package "tmux"} new-session -A -s 0
    '';
  };
}
