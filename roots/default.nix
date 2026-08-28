{
  lib,
  pkgs,
  username,
  ...
}:

{
  home = {
    inherit username;
    homeDirectory =
      if pkgs.stdenv.hostPlatform.isDarwin then "/Users/${username}" else "/home/${username}";
    stateVersion = "25.05";
    packages =
      (with pkgs; [
        autojump
        bash
        bat
        bottom
        cloc
        eza
        fastfetch
        fd
        jq
        markdownlint-cli2
        ripgrep
        watch
        yq
      ])
      ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.tcptraceroute ];
    sessionPath = [
      "$HOME/bin"
      "$HOME/.cargo/bin"
      "$HOME/.local/bin"
      "$HOME/.krew/bin"
      "$HOME/go/bin"
      "$HOME/.local/share/pnpm"
    ];
    sessionVariables = {
      EDITOR = "nvim";
      LANG = "C.UTF-8";
      PNPM_HOME = "$HOME/.local/share/pnpm";
    };
  };

  programs = {
    home-manager.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
    fzf.enable = true;
  };

  xdg.enable = true;
}
