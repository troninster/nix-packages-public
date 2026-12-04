{
  lib,
  githubCliGoModule,
  fetchFromGitHub,
  ...
}:

githubCliGoModule rec {
  pname = "github-cli";
  version = "2.106.1";

  src = fetchFromGitHub {
    owner = "cli";
    repo = "cli";
    rev = "v${version}";
    hash = "sha256-suLzzy113dLBd5S4V1UDJUnNSVNCmqN4DvxEZSaf40I=";
  };

  vendorHash = "sha256-Be3ziofiKo2ZrsM0bpb310DrbQhELDTY+R4qdpbHBUo=";

  subPackages = [ "cmd/gh" ];

  ldflags = [
    "-s"
    "-w"
    "-X github.com/cli/cli/v2/internal/build.Version=${version}"
    "-X github.com/cli/cli/v2/internal/build.Date=1970-01-01"
  ];

  doCheck = false;

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    "$out/bin/gh" --version | grep -F "gh version ${version} "
    runHook postInstallCheck
  '';

  meta = {
    description = "GitHub command line tool";
    homepage = "https://github.com/cli/cli";
    changelog = "https://github.com/cli/cli/releases/tag/v${version}";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "gh";
  };
}
