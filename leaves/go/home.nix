{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.go.enable {
    home.packages = with pkgs; [
      go
      delve
      gofumpt
      golangci-lint
      gopls
      goreleaser
    ];
  };
}
