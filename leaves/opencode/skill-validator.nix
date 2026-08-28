{
  buildGoModule,
  fetchFromGitHub,
  lib,
}:
buildGoModule rec {
  pname = "skill-validator";
  version = "1.6.1";

  src = fetchFromGitHub {
    owner = "agent-ecosystem";
    repo = "skill-validator";
    rev = "v${version}";
    hash = "sha256-vE3iTGRrWdSS78l3kcOSTO+fAp5DCg1hujuOa44uaqY=";
  };
  vendorHash = "sha256-q8JRenRhDEzYO9Ub3SnDQ7phG0bWRJzDU2vPDllIrwU=";
  subPackages = [ "cmd/skill-validator" ];

  meta = {
    description = "Validate Agent Skill packages";
    homepage = "https://github.com/agent-ecosystem/skill-validator";
    license = lib.licenses.mit;
    mainProgram = "skill-validator";
  };
}
