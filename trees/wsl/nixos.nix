{
  config,
  inputs,
  lib,
  pkgs,
  username,
  ...
}:
{
  imports = [ inputs.nixos-wsl.nixosModules.default ];
  wsl = {
    enable = true;
    defaultUser = username;
    useWindowsDriver = true;
  };
  environment.systemPackages = with pkgs; [
    wsl-open
    xdg-utils
  ];
  environment.sessionVariables.LD_LIBRARY_PATH = [ "${config.wsl.wslLib}/lib" ];
  services.dbus.enable = true;
  programs.dconf.enable = true;
  networking.hostName = lib.mkDefault "coconix-wsl";
}
