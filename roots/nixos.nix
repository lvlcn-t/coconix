{
  hostname,
  pkgs,
  username,
  ...
}:
{
  networking.hostName = hostname;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;
  programs.fish.enable = true;
  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [
      "docker"
      "wheel"
    ];
    shell = pkgs.fish;
  };
  system.stateVersion = "25.05";
}
