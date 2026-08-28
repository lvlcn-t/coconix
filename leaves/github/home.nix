{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.github.enable {
    home.packages = with pkgs; [
      act
      gh
      github-copilot-cli
    ];
    programs.git.includes = [
      {
        condition = "hasconfig:remote.*.url:git@github.com*/**";
        contents.user = {
          name = "lvlcn-t";
          email = "75443136+lvlcn-t@users.noreply.github.com";
        };
      }
      {
        condition = "hasconfig:remote.*.url:https://github.com/**";
        contents.user = {
          name = "lvlcn-t";
          email = "75443136+lvlcn-t@users.noreply.github.com";
        };
      }
    ];
  };
}
