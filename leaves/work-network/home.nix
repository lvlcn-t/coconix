{ config, lib, ... }:
{
  config = lib.mkIf config.myFeatures.work-network.enable {
    home.sessionVariables = {
      HTTP_PROXY = "http://sia-lb.telekom.de:8080";
      HTTPS_PROXY = "http://sia-lb.telekom.de:8080";
      NO_PROXY = "localhost,127.0.0.1,.telekom.de";
      http_proxy = "http://sia-lb.telekom.de:8080";
      https_proxy = "http://sia-lb.telekom.de:8080";
      no_proxy = "localhost,127.0.0.1,.telekom.de";
    };
  };
}
