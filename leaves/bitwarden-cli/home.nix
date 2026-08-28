{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.bitwarden-cli.enable {
    home.packages = [ pkgs.bitwarden-cli ];
    programs.fish.functions = {
      bw-unlock = {
        description = "Unlock Bitwarden for this shell only";
        body = ''
          set -l session (bw unlock --raw)
          or return
          set -gx BW_SESSION "$session"
          set -e session
          bw sync >/dev/null
        '';
      };
      bw-lock = {
        description = "Lock Bitwarden and forget this shell's session";
        body = ''
          bw lock
          set -e BW_SESSION
        '';
      };
      bw-env = {
        description = "Run a command with one Bitwarden password as an environment variable";
        body = ''
          if test (count $argv) -lt 3
            echo "usage: bw-env VARIABLE ITEM COMMAND [ARGS...]" >&2
            return 2
          end
          set -l variable $argv[1]
          set -l item $argv[2]
          set -lx $variable (bw get password "$item")
          or return
          command $argv[3..-1]
        '';
      };
    };
  };
}
