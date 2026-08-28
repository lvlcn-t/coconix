{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.starship.enable {
    programs.starship = {
      enable = true;
      enableFishIntegration = true;
      settings = builtins.fromTOML (builtins.readFile ./starship.toml);
    };
  };
}
