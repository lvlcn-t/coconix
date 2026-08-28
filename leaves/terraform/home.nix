{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.terraform.enable { home.packages = [ pkgs.opentofu ]; };
}
