{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.docker.enable { virtualisation.docker.enable = true; };
}
