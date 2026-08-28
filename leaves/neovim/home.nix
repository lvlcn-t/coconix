{
  config,
  inputs,
  lib,
  ...
}:
{
  config = lib.mkIf config.myFeatures.neovim.enable {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      withPython3 = true;
      withRuby = true;
    };
    xdg.configFile.nvim.source = inputs.kickstart-nvim;
  };
}
