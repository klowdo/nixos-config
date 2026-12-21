# nix-update: teams-for-linux
final: prev: {
  teams-for-linux = prev.teams-for-linux.overrideAttrs (old: {
    version = "2.36.0";

    src = prev.fetchFromGitHub {
      owner = "IsmaelMartinez";
      repo = "teams-for-linux";
      rev = "v2.36.0";
      hash = "sha256-SiElycRdZs9Mos+QfJRnd+RQKmZ4+0qQi7F0U29+How=";
    };

    npmDeps = prev.fetchNpmDeps {
      src = prev.fetchFromGitHub {
        owner = "IsmaelMartinez";
        repo = "teams-for-linux";
        rev = "v2.36.0";
        hash = "sha256-SiElycRdZs9Mos+QfJRnd+RQKmZ4+0qQi7F0U29+How=";
      };
      hash = "sha256-5jVforAkbSO+pHemqUa+JbkP8lWihbMd0iVMQA8SDa4=";
    };
  });
}
