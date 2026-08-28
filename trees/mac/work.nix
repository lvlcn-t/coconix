{ lib, ... }:
{
  my.machine.role = "work";
  homebrew.casks = [
    "eurkey-next"
    "maccy"
    "obsidian"
  ];
  myFeatures =
    lib.genAttrs
      [
        "aerospace"
        "azure"
        "bitwarden"
        "bitwarden-cli"
        "brave"
        "containers"
        "docker"
        "fish"
        "ghostty"
        "git"
        "github"
        "gitlab"
        "go"
        "grafana"
        "javascript"
        "k8s"
        "neovim"
        "opencode"
        "python"
        "starship"
        "terraform"
        "tmux"
        "vscode"
        "work-network"
      ]
      (_: {
        enable = true;
      });
}
