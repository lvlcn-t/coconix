{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.podman.enable { home.packages = [ pkgs.podman ]; };
}
