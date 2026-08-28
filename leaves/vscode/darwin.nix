{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.vscode.enable { homebrew.casks = [ "visual-studio-code" ]; };
}
