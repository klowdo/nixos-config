{
  config,
  lib,
  pkgs,
  ...
}:
with lib; let
  cfg = config.features.sync.git-sync;
in {
  options.features.sync.git-sync = {
    enable = mkEnableOption "auto commit, pull and push of git repositories";

    repositories = mkOption {
      type = types.attrsOf (types.submodule {
        options = {
          path = mkOption {type = types.str;};
          uri = mkOption {type = types.str;};
          interval = mkOption {
            type = types.int;
            default = 300;
          };
        };
      });
      default = {};
    };
  };

  config = mkIf cfg.enable {
    services.git-sync = {
      enable = true;
      repositories = mapAttrs (_: repo:
        repo
        // {
          extraPackages = with pkgs; [openssh pre-commit go gitleaks];
        })
      cfg.repositories;
    };
  };
}
