{
  pkgs,
  lib,
  ...
}: {
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
    package = pkgs.hyprland;
    portalPackage = pkgs.xdg-desktop-portal-hyprland;
  };

  # Workaround: nixpkgs passes the raw Hyprland binary to UWSM instead of start-hyprland
  # https://github.com/hyprwm/Hyprland/discussions/12661
  programs.uwsm.waylandCompositors.hyprland = {
    prettyName = "Hyprland";
    binPath = lib.mkForce "/run/current-system/sw/bin/start-hyprland";
  };

  systemd.user.units = let
    keepSessionAliveOnSwitch = {
      overrideStrategy = "asDropin";
      text = ''
        [Service]
        X-RestartIfChanged=false
      '';
    };
  in {
    "wayland-wm@.service" = keepSessionAliveOnSwitch;
    "wayland-session-bindpid@.service" = keepSessionAliveOnSwitch;
  };

  security.pam.services.hyprlock = {
    fprintAuth = true;
    # Don't use fprintAuth - it doesn't work correctly with the default stack
    # Instead, use custom PAM text to ensure "sufficient" control for both methods
    #   text = ''
    #     # Account management
    #     account required pam_unix.so
    #
    #     # Authentication - both are "sufficient" meaning first success wins
    #     auth sufficient pam_unix.so try_first_pass likeauth nullok
    #     auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so
    #     auth required pam_deny.so
    #
    #     # Password management
    #     password sufficient pam_unix.so nullok sha512
    #
    #     # Session management
    #     session required pam_unix.so
    #     session required pam_env.so conffile=/etc/pam/environment readenv=0
    #   '';
  };

  services.logind.settings.Login = {
    HandleLidSwitch = "suspend";
    HandleLidSwitchExternalPower = "suspend";
    HandleLidSwitchDocked = "ignore";
  };
}
