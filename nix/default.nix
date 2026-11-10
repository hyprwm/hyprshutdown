{
  lib,
  stdenv,
  cmake,
  pkg-config,
  glaze,
  hyprtoolkit,
  version ? "git",
}:
stdenv.mkDerivation {
  pname = "hyprshutdown";
  inherit version;

  src = ../.;

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    (glaze.override { enableSSL = false; })
    hyprtoolkit
  ];

  meta = {
    homepage = "https://github.com/hyprwm/hyprshutdown";
    description = "A graceful shutdown utility for Hyprland";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
    mainProgram = "hyprshutdown";
  };
}
