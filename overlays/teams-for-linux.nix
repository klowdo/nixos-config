# nix-update: teams-for-linux
final: prev: {
  teams-for-linux = prev.teams-for-linux.overrideAttrs (old: {
    version = "2.38.0";

    src = prev.fetchFromGitHub {
      owner = "IsmaelMartinez";
      repo = "teams-for-linux";
      rev = "v2.38.0";
      hash = "sha256-BCydjxx/o70LfBfunytbzKeVjHRbYIdYUAtYxjMJcyk=";
    };

    npmDeps = prev.fetchNpmDeps {
      src = prev.fetchFromGitHub {
        owner = "IsmaelMartinez";
        repo = "teams-for-linux";
        rev = "v2.38.0";
        hash = "sha256-BCydjxx/o70LfBfunytbzKeVjHRbYIdYUAtYxjMJcyk=";
      };
      hash = "sha256-lrkWBiOOT/wfzgwZuYiDbG5r/zP3nPhqga/OCLwucsI=";
    };
  });
}
