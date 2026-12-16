# nix-update: sesh
final: prev: {
  sesh = prev.sesh.overrideAttrs (oldAttrs: rec {
    version = "2.38.0";

    src = prev.fetchFromGitHub {
      owner = "joshmedeski";
      repo = "sesh";
      rev = "v${version}";
      hash = "sha256-mcZzY8fTAAZvb7v3Z6Qj5gmK5KLWLZfykTp1tM/KEMg=";
    };

    ldflags = [
      "-s"
      "-w"
      "-X main.version=${version}"
    ];

    vendorHash = "sha256-l7q2N97OYcb8ycUzyt2R40Tg6DXE1SQwjydUOlOgRZo=";
  });
}
