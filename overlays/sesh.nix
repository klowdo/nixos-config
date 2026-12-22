# nix-update: sesh
final: prev: {
  sesh = prev.sesh.overrideAttrs (oldAttrs: rec {
    version = "2.39.0";

    src = prev.fetchFromGitHub {
      owner = "joshmedeski";
      repo = "sesh";
      rev = "v${version}";
      hash = "sha256-GOarTdIel5txY0+1Bu2Pjq9SX+DiwMIOM/Yf6/qBan8=";
    };

    ldflags = [
      "-s"
      "-w"
      "-X main.version=${version}"
    ];

    vendorHash = "sha256-q0Epbh69ASkV/KJSKoKzvbUL27OK36YXEuBUPpnB4Eo=";
  });
}
