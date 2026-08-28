{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.javascript.enable {
    home.packages = with pkgs; [
      bun
      nodejs
      pnpm
      prettier
      typescript-language-server
    ];
  };
}
