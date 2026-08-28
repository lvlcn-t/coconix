{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.ghostty.enable { homebrew.casks = [ "ghostty" ]; };
}
