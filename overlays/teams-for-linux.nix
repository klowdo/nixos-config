# nix-update: teams-for-linux
final: prev: {
  teams-for-linux = prev.teams-for-linux.overrideAttrs (old: {
    version = "2.34.0";

    src = prev.fetchFromGitHub {
      owner = "IsmaelMartinez";
      repo = "teams-for-linux";
      rev = "v2.34.0";
      hash = "sha256-TMFF2KjgLEA1BL8u2xfZiZZa/RwRZCoueDmK73wx1co=";
    };

    npmDeps = prev.fetchNpmDeps {
      src = prev.fetchFromGitHub {
        owner = "IsmaelMartinez";
        repo = "teams-for-linux";
        rev = "v2.34.0";
        hash = "sha256-TMFF2KjgLEA1BL8u2xfZiZZa/RwRZCoueDmK73wx1co=";
      };
      hash = "sha256-53EDFNBzQwrxHzLzRgxeTpGMDIci7l3nWh8snB7ESLI=";
    };
  });
}
