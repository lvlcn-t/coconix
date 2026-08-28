{
  fetchurl,
  lib,
  stdenvNoCC,
  unzip,
}:
let
  version = "1.29.0";
  artifact =
    if stdenvNoCC.hostPlatform.isDarwin then "azd-darwin-arm64.zip" else "azd-linux-amd64.tar.gz";
  sha256 =
    if stdenvNoCC.hostPlatform.isDarwin then
      "a530d1bb4473a5d68821a705d9bc6d35debe4dc04da85a3687db7e3a531cd0ca"
    else
      "a4ae244eabe46e007ab2e587fdabf7865bb62d426d03cc4d4b814f72d68487c0";
in
stdenvNoCC.mkDerivation {
  pname = "azure-dev-cli";
  inherit version;
  src = fetchurl {
    url = "https://github.com/Azure/azure-dev/releases/download/azure-dev-cli_${version}/${artifact}";
    inherit sha256;
  };
  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ unzip ];
  sourceRoot = ".";
  installPhase = ''
    runHook preInstall
    install -Dm755 azd "$out/bin/azd"
    runHook postInstall
  '';
  meta = {
    description = "Azure Developer CLI";
    homepage = "https://github.com/Azure/azure-dev";
    license = lib.licenses.mit;
    mainProgram = "azd";
    platforms = [
      "x86_64-linux"
      "aarch64-darwin"
    ];
  };
}
