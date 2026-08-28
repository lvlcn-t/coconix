{
  config,
  lib,
  pkgs,
  ...
}:
let
  isWork = config.my.machine.role == "work";
  agentsRepository =
    if isWork then
      "git@gitlab.devops.telekom.de:red-october/agents.git"
    else
      "https://github.com/lvlcn-t/agents.git";
  skill-validator = pkgs.callPackage ./skill-validator.nix { };
  opencodeSync = pkgs.writeShellApplication {
    name = "opencode-sync";
    runtimeInputs = [ pkgs.git ];
    text = ''
      repository=${lib.escapeShellArg agentsRepository}
      ${builtins.readFile ./opencode-sync.sh}
    '';
  };
in
{
  config = lib.mkIf config.myFeatures.opencode.enable {
    home.packages =
      with pkgs;
      [
        opencode
        wakatime-cli
      ]
      ++ [
        opencodeSync
        skill-validator
      ];
    home.activation.opencodeSync = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      if ! ${opencodeSync}/bin/opencode-sync; then
        echo "warning: could not synchronize the OpenCode agents checkout; run opencode-sync after authentication is available" >&2
      fi
    '';
  };
}
