{ lib, featuresDir }:
let
  directories = lib.filterAttrs (_: type: type == "directory") (builtins.readDir featuresDir);
  names = builtins.attrNames directories;
  file = name: layer: featuresDir + "/${name}/${layer}.nix";
  existing = paths: lib.filter builtins.pathExists paths;
  optionsModule = { lib, ... }: {
    options = {
      my.machine.role = lib.mkOption {
        type = lib.types.enum [
          "private"
          "work"
        ];
        description = "Role of this machine, used for role-specific feature behavior.";
      };
      myFeatures = lib.genAttrs names (name: {
        enable = lib.mkEnableOption "the ${name} feature";
      });
    };
  };
in
{
  inherit names;
  homeModules = [ optionsModule ] ++ lib.concatMap (name: existing [ (file name "home") ]) names;
  nixosModules = [ optionsModule ] ++ lib.concatMap (name: existing [ (file name "nixos") ]) names;
  darwinModules = [ optionsModule ] ++ lib.concatMap (name: existing [ (file name "darwin") ]) names;
}
