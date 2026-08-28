{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.aerospace.enable {
    homebrew.casks = [ "nikitabobko/tap/aerospace" ];
  };
}
