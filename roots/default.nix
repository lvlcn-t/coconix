{ pkgs, ... }:

{
  home.packages = with pkgs; [
    autojump
    bash
    bat
    bottom
    cloc
    direnv
    eza
    fastfetch
    fd
    fzf
    jq
    markdownlint-cli2
    ripgrep
    tcptraceroute
    watch
    yq
  ];
}