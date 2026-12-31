# nix-update: sesh
final: prev: {
  sesh = prev.sesh.overrideAttrs (oldAttrs: rec {
    version = "2.40.0";

    src = prev.fetchFromGitHub {
      owner = "joshmedeski";
      repo = "sesh";
      rev = "v${version}";
      hash = "sha256-2LrVqvDY+x6Ixnu/G9V627X9pGbqXOkxZoPyh9+9TUA=";
    };

    ldflags = [
      "-s"
      "-w"
      "-X main.version=${version}"
    ];

    vendorHash = "sha256-sWsD5KtVewiBfAH7FNAj4F52Gj1GtIult69Wz40fFcA=";
  });
}
