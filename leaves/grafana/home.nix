{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.grafana.enable {
    home.packages = [ pkgs.gcx ];
  };
}
