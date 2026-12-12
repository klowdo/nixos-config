# nix-update: teams-for-linux
final: prev: {
  teams-for-linux = prev.teams-for-linux.overrideAttrs (old: {
    version = "2.35.0";

    src = prev.fetchFromGitHub {
      owner = "IsmaelMartinez";
      repo = "teams-for-linux";
      rev = "v2.35.0";
      hash = "sha256-LeOJkoDeAs4ogH01W/YW9mcSxAhFggeOFTaFUNfsOaA=";
    };

    npmDeps = prev.fetchNpmDeps {
      src = prev.fetchFromGitHub {
        owner = "IsmaelMartinez";
        repo = "teams-for-linux";
        rev = "v2.35.0";
        hash = "sha256-LeOJkoDeAs4ogH01W/YW9mcSxAhFggeOFTaFUNfsOaA=";
      };
      hash = "sha256-eF37ikPSs7D5hyJfqlIEfYXlFWLa7FEoTCgn+xBTMQs=";
    };
  });
}
