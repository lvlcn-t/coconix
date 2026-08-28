{ lib, pkgs, ... }:
{
  environment.systemPackages = [ pkgs.ffmpeg ];
  my.machine.role = "private";
  myFeatures =
    lib.genAttrs
      [
        "bitwarden-cli"
        "fish"
        "gcp"
        "git"
        "github"
        "gitlab"
        "go"
        "javascript"
        "neovim"
        "opencode"
        "podman"
        "python"
        "starship"
        "terraform"
        "tmux"
      ]
      (_: {
        enable = true;
      });
}
