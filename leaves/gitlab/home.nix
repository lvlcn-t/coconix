{
  config,
  lib,
  pkgs,
  ...
}:
let
  isWork = config.my.machine.role == "work";
  componentToolsVersion = "v0.1.0";
  installComponentTools = pkgs.writeShellApplication {
    name = "install-component-tools";
    runtimeInputs = with pkgs; [
      git
      go
    ];
    text = "go install gitlab.devops.telekom.de/red-october/components/component-tools@${componentToolsVersion}";
  };
  privateIdentity = [
    {
      condition = "hasconfig:remote.*.url:git@gitlab.com*/**";
      contents.user = {
        name = "lvlcn-t";
        email = "20143929-lvlcn-t@users.noreply.gitlab.com";
      };
    }
    {
      condition = "hasconfig:remote.*.url:https://gitlab.com/**";
      contents.user = {
        name = "lvlcn-t";
        email = "20143929-lvlcn-t@users.noreply.gitlab.com";
      };
    }
  ];
  workIdentity = [
    {
      condition = "hasconfig:remote.*.url:git@gitlab.devops.telekom.de*/**";
      contents.user = {
        name = "Tom Vendolsky";
        email = "tom.vendolsky@telekom.de";
      };
    }
    {
      condition = "hasconfig:remote.*.url:https://gitlab.devops.telekom.de/**";
      contents.user = {
        name = "Tom Vendolsky";
        email = "tom.vendolsky@telekom.de";
      };
    }
  ];
in
{
  config = lib.mkIf config.myFeatures.gitlab.enable {
    home.packages =
      with pkgs;
      [
        gitlab-ci-local
        glab
      ]
      ++ lib.optionals isWork [ installComponentTools ];
    home.sessionVariables = lib.mkIf isWork {
      GOPRIVATE = "gitlab.devops.telekom.de/*";
    };
    programs.git.includes = privateIdentity ++ lib.optionals isWork workIdentity;
  };
}
