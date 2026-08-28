{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.python.enable {
    home.packages = with pkgs; [
      python314
      ruff
      uv
    ];
  };
}
