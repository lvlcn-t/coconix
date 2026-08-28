{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.bitwarden.enable { };
}
