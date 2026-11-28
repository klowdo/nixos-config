{
  pkgs,
  config,
  inputs,
  ...
}: {
  imports = [
    ./home.nix
    ./dotfiles
    ./dellicious-monitors.nix
    ../features
    ../common
    ../common/optional/sops.nix
    ../common/optional/vial.nix
  ];

  features = {
    cli = {
      kitty.enable = true;
      zsh.enable = true;
      fastfetch.enable = true;
      fzf.enable = true;
      yazi.enable = true;
      password-store.enable = false;
      taskwarrior.enable = true;
      tmux.enable = true;
      sesh.enable = true;
      gh.enable = true;
      claude-code = {
        enable = true;
        enableNotifications = false;
      };

      bitwarden-wofi.enable = false;
      ssh.enable = true;
      git-repo-manager.enable = true;
      zellij.enable = false;
      archives.enable = true;
      circumflex.enable = true;
      cool-retro-term.enable = true;
      worktrunk.enable = true;
      workmux.enable = true;
      gitlab-cli.enable = true;
      tools.enable = true;
      herdr.enable = true;
      auto-shell = {
        enable = true;
        availableShells = builtins.attrNames (import ../../devshells {inherit pkgs inputs;});
        shells = {
          zig = {
            paths = ["~/dev/github/libsrapli"];
          };
        };
        includes = ["~/dev/github/autoshell.toml"];
      };
    };
    desktop = {
      wayland.enable = true;
      hyprland.enable = true;
      fonts.enable = true;
      tailscale-systray.enable = true;
      clipboard.enable = false;
      calculator.enable = true;
      todo.enable = false;
      nautilus.enable = true;
      darkman.enable = true;
      bitwarden.enable = false;
      which-key.enable = true;
      kando.enable = false;
      munder-difflin.enable = false;
      wayscriber.enable = true;
      vicinae = {
        enable = true;
        enableHyprlandSupport = true;
      };
      bar = {
        # hyprpanel.enable = true;
        # ashell.enable = true;
        caelestia = {
          enable = true;
          useSessionMenu = true;
        };
      };
      loginManager.enable = true;
      monitor-webhook.enable = true;
      go-hass-agent.enable = false;
    };

    defaults = {
      enable = true;
      launcher = {
        command = "vicinae toggle";
        inherit (config.programs.vicinae) package;
        # "${pkgs.killall}/bin/killall wofi || wofi --show drun --allow-images"
        dmenuMode = "vicinae dmenu";
      };
      browser = {
        command = "firefox";
        package = config.programs.firefox.finalPackage;
      };
      terminal = {
        command = "kitty";
        package = pkgs.kitty;
      };
    };
    development = {
      claude-desktop.enable = true;
      copilot-cli.enable = true;
      opencode = {
        enable = true;
        apiKeySecrets = {};
        model = "github-copilot/claude-sonnet-4.5";
      };
      wakapi.enable = true;
      tools = {
        rider.enable = false;
        goland.enable = false;
        rustrover.enable = true;
        libreoffice.enable = false;
        junie = {
          enable = true;
          apiKeySecret = "applications/jetbrains-junie/token";
        };
      };
      languages = {
        dotnet.enable = true;
        go = {
          enable = true;
          privateModules = ["github.com/volvo-cars/*"];
        };
        rust.enable = true;
      };
      mcp-gateway.enable = false;
      cura.enable = false;
      orca.enable = false;
      super-slicer.enable = false;
      bambu-studio.enable = true;
      nix-flatpak.enable = true;
      freecad.enable = true;
      mongo-compass.enable = false;
      kubernetes = {
        enable = true;
        kubeconfigSecret = "kubernetes/kubeconfig";
      };
    };
    media = {
      firefox.enable = true;
      spicetify.enable = true;
      spotify-player.enable = true;
      zathura.enable = true;
      deezer.enable = false;
      music-assistant = {
        enable = false;
        url = "https://music.home.flixen.se";
      };
      pinta.enable = true;
    };
    communication = {
      zoom.enable = false;
      vesktop.enable = true;
      neomutt.enable = false;
      slack.enable = true;
      ferdium.enable = false;
      teams.enable = true;
    };
    hardware = {
      zsa-moonlander = {
        enable = true;
        enableQmkTools = false;
      };
      bluetooth.enable = true;
    };
    gaming = {
      heroic.enable = true;
      steam-link.enable = true;
    };
    sync = {
      syncthing.enable = true;
      git-sync = {
        enable = true;
        repositories.docs = {
          path = "/home/klowdo/docs";
          uri = "git@github.com:klowdo/docs.git";
        };
      };
    };
  };

  wayland.windowManager.hyprland = {
    settings = {
      input = {
        touchpad = {
          scroll_factor = 0.2;
          disable_while_typing = true;
        };
        kb_layout = "us,se";
        kb_options = "grp:win_space_toggle,ctrl:nocaps";
        follow_mouse = 1;
        float_switch_override_focus = 0;

        sensitivity = 0;
      };

      device = [
        {
          name = "beekeeb-piantor-keyboard";
          kb_layout = "us,se";
        }
        {
          name = "zsa-technology-labs-moonlander-mark-i-keyboard";
          kb_layout = "us,se";
        }
        {
          name = "zsa-technology-labs-moonlander-mark-i";
          kb_layout = "us,se";
        }
        {
          name = "mouse";
          sensitivity = -0.5;
        }
      ];
    };
  };
}
