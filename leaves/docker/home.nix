{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.docker.enable {
    home.packages = with pkgs; [
      docker
      docker-compose
    ];
  };
}
