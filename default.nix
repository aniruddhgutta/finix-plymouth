{ lib, stdenv }:

stdenv.mkDerivation {
  pname = "finix-plymouth";
  version = "0.1.0";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./Makefile
      ./finix-theme.plymouth.in
      ./finix-theme.script
      ./images
    ];
  };

  dontBuild = true;

  installPhase = ''
    make install PREFIX=$out/share DESTDIR=
  '';

  meta = {
    description = "Finix Plymouth boot theme";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ aanderse ];
    platforms = lib.platforms.linux;
  };
}
