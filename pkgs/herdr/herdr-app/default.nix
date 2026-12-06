{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeWrapper,
  libxcb,
  libxkbcommon,
  wayland,
  vulkan-loader,
  libGL,
  fontconfig,
  freetype,
  libx11,
  libxcursor,
  libxi,
  libxrandr,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "herdr-app";
  version = "0.1.20";

  src = fetchurl {
    url = "https://releases.herdr.dev/app/${finalAttrs.version}/herdr-app-linux-x86_64.tar.gz";
    hash = "sha256-1Supe3KzGeBFe8z5dInL6ltjb9v7+OUHMvt9F8K80tQ=";
  };

  nativeBuildInputs = [autoPatchelfHook makeWrapper];
  buildInputs = [libxcb libxkbcommon stdenv.cc.cc.lib];

  runtimeLibs = lib.makeLibraryPath [
    wayland
    vulkan-loader
    libGL
    fontconfig
    freetype
    libxkbcommon
    libx11
    libxcursor
    libxi
    libxrandr
  ];

  installPhase = ''
    install -Dm755 herdr-app $out/libexec/herdr-app
    makeWrapper $out/libexec/herdr-app $out/bin/herdr-app \
      --prefix LD_LIBRARY_PATH : ${finalAttrs.runtimeLibs}
    install -Dm644 herdr-app.svg $out/share/icons/hicolor/scalable/apps/herdr-app.svg
    install -Dm644 /dev/stdin $out/share/applications/herdr-app.desktop <<DESKTOP
    [Desktop Entry]
    Type=Application
    Name=Herdr
    Exec=herdr-app
    Icon=herdr-app
    StartupWMClass=herdr-app
    Categories=Development;TerminalEmulator;
    DESKTOP
  '';

  meta = {
    description = "Herdr desktop app";
    homepage = "https://github.com/herdrdev/herdr-app";
    license = lib.licenses.asl20;
    mainProgram = "herdr-app";
    platforms = ["x86_64-linux"];
    sourceProvenance = [lib.sourceTypes.binaryNativeCode];
  };
})
