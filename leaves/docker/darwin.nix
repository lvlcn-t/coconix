{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.docker.enable {
    homebrew.casks = [ "docker-desktop" ];
  };
}
