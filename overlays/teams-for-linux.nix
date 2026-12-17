# nix-update: teams-for-linux
final: prev: {
  teams-for-linux = prev.teams-for-linux.overrideAttrs (old: {
    version = "2.35.1";

    src = prev.fetchFromGitHub {
      owner = "IsmaelMartinez";
      repo = "teams-for-linux";
      rev = "v2.35.1";
      hash = "sha256-7kF6Xpk8/W3HOPBvqozyNca10vmJzC5cc/N027kJU6U=";
    };

    npmDeps = prev.fetchNpmDeps {
      src = prev.fetchFromGitHub {
        owner = "IsmaelMartinez";
        repo = "teams-for-linux";
        rev = "v2.35.1";
        hash = "sha256-7kF6Xpk8/W3HOPBvqozyNca10vmJzC5cc/N027kJU6U=";
      };
      hash = "sha256-eYQ24IBBrPQcKx7TAp7BnH7msBq15Mlk6UGhS6nagyw=";
    };
  });
}
