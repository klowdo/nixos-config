{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:
stdenv.mkDerivation {
  pname = "rex-server";
  version = "0-unstable-2026-12-03";

  src = fetchurl {
    url = "https://dl.superlogical.com/releases/rex/stable/fd6318a2a8b1aeb29f554dc25d55aaaa8febbdb0/rex-linux-amd64.tar.gz";
    hash = "sha256-XtvQI+g3uIzDdrVHrAyECAkZMLphy5QeW0KdoeIqGaw=";
  };

  sourceRoot = ".";
  nativeBuildInputs = [autoPatchelfHook];

  installPhase = ''
    install -Dm755 rex $out/bin/rex
  '';

  meta = {
    description = "Rex terminal server for coding agents by Superlogical";
    homepage = "https://www.superlogical.com/rex";
    license = lib.licenses.unfree;
    mainProgram = "rex";
    platforms = ["x86_64-linux"];
    sourceProvenance = [lib.sourceTypes.binaryNativeCode];
  };
}
