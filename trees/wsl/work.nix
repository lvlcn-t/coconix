{ lib, ... }:
{
  wsl.wslConf.network.generateResolvConf = false;
  my.machine.role = "work";
  myFeatures =
    lib.genAttrs
      [
        "azure"
        "bitwarden-cli"
        "containers"
        "fish"
        "gcp"
        "git"
        "github"
        "gitlab"
        "go"
        "grafana"
        "javascript"
        "k8s"
        "neovim"
        "opencode"
        "podman"
        "python"
        "starship"
        "terraform"
        "tmux"
        "work-network"
      ]
      (_: {
        enable = true;
      });
}
