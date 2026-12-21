{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  ext = inputs.nix-vscode-extensions.extensions.${pkgs.system}.vscode-marketplace;
in
{
  config = lib.mkIf config.myFeatures.vscode.enable {
    programs.vscode = {
      enable = true;
      package = null;
      mutableExtensionsDir = false;
      profiles.default = {
        userSettings = {
          "workbench.sideBar.location" = "right";
          "workbench.iconTheme" = "material-icon-theme";
        };
        extensions = with ext; [
          a-h.templ
          astral-sh.ty
          bradlc.vscode-tailwindcss
          charliermarsh.ruff
          christian-kohler.path-intellisense
          davidanson.vscode-markdownlint
          donjayamanne.githistory
          ecmel.vscode-html-css
          editorconfig.editorconfig
          edwinhuish.better-comments-next
          esbenp.prettier-vscode
          github.github-vscode-theme
          github.vscode-pull-request-github
          gitlab.gitlab-workflow
          golang.go
          hashicorp.terraform
          lumirelle.shell-format-rev
          mhutchie.git-graph
          ms-azuretools.vscode-bicep
          ms-azuretools.vscode-containers
          ms-dotnettools.vscode-dotnet-runtime
          ms-vscode-remote.remote-containers
          ms-vscode.powershell
          njpwerner.autodocstring
          oderwat.indent-rainbow
          pkief.material-icon-theme
          redhat.vscode-yaml
          stivo.tailwind-fold
          tamasfe.even-better-toml
          unifiedjs.vscode-mdx
          vscodevim.vim
          waderyan.gitblame
          wakatime.vscode-wakatime
          wholroyd.jinja
          yzhang.markdown-all-in-one
        ];
      };
    };
  };
}
