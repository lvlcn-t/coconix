{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.aerospace.enable {
    xdg.configFile."aerospace/aerospace.toml".source = ./aerospace.toml;
  };
}
