{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.containers.enable {
    home.packages = with pkgs; [
      cosign
      hadolint
      skopeo
    ];
  };
}
