{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.brave.enable { homebrew.casks = [ "brave-browser" ]; };
}
