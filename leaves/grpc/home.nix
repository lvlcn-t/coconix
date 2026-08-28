{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.myFeatures.grpc.enable {
    home.packages = with pkgs; [
      buf
      grpcui
      grpcurl
      protobuf
      protolint
    ];
  };
}
