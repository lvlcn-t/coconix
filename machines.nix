{
  wsl-private = {
    username = "tom";
    hostname = "wsl";
    profile = ./trees/wsl/private.nix;
  };

  wsl-work = {
    username = "tom";
    hostname = "wsl";
    profile = ./trees/wsl/work.nix;
  };

  mac-work = {
    username = "A200150834";
    hostname = "T0026fc39f";
    profile = ./trees/mac/work.nix;
  };
}
