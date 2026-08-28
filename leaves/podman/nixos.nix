{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.podman.enable { virtualisation.podman.enable = true; };
}
