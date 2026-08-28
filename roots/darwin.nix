{ hostname, username, ... }:
{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;
  system = {
    primaryUser = username;
    stateVersion = 6;
  };
  users.users.${username}.home = "/Users/${username}";
  networking = {
    hostName = hostname;
    computerName = hostname;
    localHostName = hostname;
  };
  homebrew = {
    enable = true;
    user = username;
    onActivation = {
      autoUpdate = false;
      cleanup = "none";
      upgrade = false;
    };
  };
}
