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
          aaron-bond.better-comments
          aykutsarac.jsoncrack-vscode
          bmalehorn.vscode-fish
          bradlc.vscode-tailwindcss
          charliermarsh.ruff
          christian-kohler.path-intellisense
          davidanson.vscode-markdownlint
          docker.docker
          donjayamanne.githistory
          dsznajder.es7-react-js-snippets
          eamodio.gitlens
          ecmel.vscode-html-css
          editorconfig.editorconfig
          esbenp.prettier-vscode
          github.github-vscode-theme
          github.vscode-pull-request-github
          gitlab.gitlab-workflow
          golang.go
          gruntfuggly.todo-tree
          hashicorp.terraform
          jasonnutter.vscode-codeowners
          lumirelle.shell-format-rev
          mads-hartmann.bash-ide-vscode
          mhutchie.git-graph
          ms-azuretools.vscode-azurefunctions
          ms-azuretools.vscode-azureresourcegroups
          ms-azuretools.vscode-bicep
          ms-azuretools.vscode-containers
          ms-azuretools.vscode-docker
          ms-dotnettools.vscode-dotnet-runtime
          ms-kubernetes-tools.vscode-kubernetes-tools
          ms-python.black-formatter
          ms-python.debugpy
          ms-python.python
          ms-python.vscode-pylance
          ms-python.vscode-python-envs
          ms-vscode-remote.remote-containers
          ms-vscode-remote.remote-wsl
          ms-vscode.makefile-tools
          ms-vscode.powershell
          njpwerner.autodocstring
          oderwat.indent-rainbow
          pkief.material-icon-theme
          quicktype.quicktype
          redhat.vscode-yaml
          rust-lang.rust-analyzer
          stivo.tailwind-fold
          tamasfe.even-better-toml
          tim-koehler.helm-intellisense
          tomoki1207.pdf
          unifiedjs.vscode-mdx
          wakatime.vscode-wakatime
          wholroyd.jinja
          yzhang.markdown-all-in-one
        ];
      };
    };
  };
}
