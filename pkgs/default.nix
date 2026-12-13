# Custom packages, that can be defined similarly to ones from nixpkgs
# You can build them using 'nix build .#example'
{pkgs, ...}: {
  # example = pkgs.callPackage ./example { };
  #
  #   #################### Packages with external source ####################
  # https://github.com/EmergentMind/nix-config/blob/14adb9899cb101d0599dc3d7aa88a70ba4cf0388/pkgs/default.nix
  # cd-gitroot = pkgs.callPackage ./cd-gitroot { };
  # zhooks = pkgs.callPackage ./zhooks { };
  # zellij-ps = pkgs.callPackage ./zellij-ps {};
  # ultimaker-cura = pkgs.callPackage ./cura {};
  appimage-tools = pkgs.callPackage ./appimage-tools {};
  bambustudio-appimage = pkgs.callPackage ./bambustudio-appimage {};
  claude-desktop = pkgs.callPackage ./claude-desktop {};
  deezer-linux = pkgs.callPackage ./deezer-linux {};
  numara-calculator = pkgs.callPackage ./numara-calculator {};
  omafiles = pkgs.callPackage ./omafiles {};
  nss-docker-ng = pkgs.callPackage ./nss-docker-ng {};
  mcp-gateway = pkgs.callPackage ./mcp-gateway {};
  hyprland-preview-share-picker = pkgs.callPackage ./hyprland-preview-share-picker {};
  # spec-kit = pkgs.callPackage ./spec-kit {};
  junie = pkgs.callPackage ./junie {};
  codegraph = pkgs.callPackage ./codegraph {};
  nvidia-greenboost = pkgs.callPackage ./nvidia-greenboost {};
  freecad-mcp = pkgs.callPackage ./freecad-mcp {};
  hyprmoncfg = pkgs.callPackage ./hyprmoncfg {};
  tmux-file-picker = pkgs.callPackage ./tmux-file-picker {};
  munder-difflin = pkgs.callPackage ./munder-difflin {};
  kanzo = pkgs.callPackage ./kanzo {};
  fp-clear-storage = pkgs.callPackage ./fp-clear-storage {};
  gh-enhance = pkgs.unstable.callPackage ./gh-enhance {buildGoModule = pkgs.unstable.buildGo127Module;};
  herdr-bar = pkgs.callPackage ./herdr/herdr-bar {};
  vim-herdr-navigation = pkgs.callPackage ./herdr/vim-herdr-navigation {};
  herdr-better-worktrees = pkgs.callPackage ./herdr/herdr-better-worktrees {};
  herdr-sesh = pkgs.callPackage ./herdr/herdr-sesh {};
  herdr-annotate = pkgs.callPackage ./herdr/herdr-annotate {};
  terminal-browser = pkgs.callPackage ./herdr/terminal-browser {};
  shepherdr = pkgs.callPackage ./herdr/shepherdr {inherit (pkgs.unstable) bun agent-browser;};
  herdr-worktrunk = pkgs.callPackage ./herdr/herdr-worktrunk {};
  herdr-app = pkgs.callPackage ./herdr/herdr-app {};
  rex-server = pkgs.callPackage ./rex-server {};
  # zsh-term-title = pkgs.callPackage ./zsh-term-title { };
}
