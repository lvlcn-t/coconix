{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.gcp.enable { home.packages = [ pkgs.google-cloud-sdk ]; };
}
