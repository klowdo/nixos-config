# nix-update: teams-for-linux
final: prev: {
  teams-for-linux = prev.teams-for-linux.overrideAttrs (old: {
    version = "2.37.0";

    src = prev.fetchFromGitHub {
      owner = "IsmaelMartinez";
      repo = "teams-for-linux";
      rev = "v2.37.0";
      hash = "sha256-L4J8ftjO4GUtkVF14z++0wZQWMzu3K4rS5UXJsjH74A=";
    };

    npmDeps = prev.fetchNpmDeps {
      src = prev.fetchFromGitHub {
        owner = "IsmaelMartinez";
        repo = "teams-for-linux";
        rev = "v2.37.0";
        hash = "sha256-L4J8ftjO4GUtkVF14z++0wZQWMzu3K4rS5UXJsjH74A=";
      };
      hash = "sha256-slCtR0Yw0EUfz2+r2Gc9B6zCt/WVt6vx883o86S9//A=";
    };
  });
}
