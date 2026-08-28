{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  azd = pkgs.callPackage ./azd.nix { };
  azctx = inputs.lvlcn-nur.packages.${pkgs.stdenv.hostPlatform.system}.azctx;
  installPsRuleAzure = pkgs.writeShellApplication {
    name = "install-psrule-azure";
    runtimeInputs = [ pkgs.powershell ];
    text = builtins.readFile ./install-psrule-azure.sh;
  };
in
{
  config = lib.mkIf config.myFeatures.azure.enable {
    home.packages =
      with pkgs;
      [
        azure-cli
        azure-functions-core-tools
        powershell
      ]
      ++ [
        azctx
        azd
        installPsRuleAzure
      ];
    home.sessionVariables = {
      AZURE_DEV_COLLECT_TELEMETRY = "no";
      FUNCTIONS_CORE_TOOLS_TELEMETRY_OPTOUT = "true";
    };
  };
}
