# nix-update: sesh
final: prev: {
  sesh = prev.sesh.overrideAttrs (oldAttrs: rec {
    version = "2.36.0";

    src = prev.fetchFromGitHub {
      owner = "joshmedeski";
      repo = "sesh";
      rev = "v${version}";
      hash = "sha256-55M+bOQv8XzeHsoqZ/Z8NcutX0XK1EUb8kzdNwJCoLM=";
    };

    ldflags = [
      "-s"
      "-w"
      "-X main.version=${version}"
    ];

    vendorHash = "sha256-l7q2N97OYcb8ycUzyt2R40Tg6DXE1SQwjydUOlOgRZo=";
  });
}
