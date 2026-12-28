{
  lib,
  stdenv,
  pkgs,
}:

let
  version = "1.13.0_5";
  baseVersion = builtins.head (lib.strings.splitString "_" version);
in
stdenv.mkDerivation {
  pname = "glewmx";
  inherit version;

  srcs = [
    (pkgs.fetchurl {
      url = "https://launchpad.net/ubuntu/+archive/primary/+files/glewmx_${builtins.replaceStrings ["_"] ["-"] version}.debian.tar.xz";
      hash = "sha256-yWhrfDSHXWEDYtjfKR80cyDKSIL5i2V6oXf9jy1qBQY=";
    })

    (pkgs.fetchurl {
      url = "https://launchpad.net/ubuntu/+archive/primary/+files/glewmx_${baseVersion}.orig.tar.gz";
      hash = "sha256-qiXcSO2EsLZLjUHN1CyPQPFJw3+i/6Oc2X9Cx40Si8c=";
    })
  ];

  sourceRoot = ".";

  buildInputs = with pkgs; [
    libGL
    libx11
  ];

  configurePhase = ''
    cd "glew-${baseVersion}"

    mv ../debian .

    for i in $(grep -v '#' debian/patches/series); do
      patch -p1 -i "debian/patches/$i"
    done

    sed -i 's|lib64|lib|' config/Makefile.linux
    sed -i '/^.PHONY: .*\.pc$/d' Makefile
  '';

  buildPhase = ''
    make -j$(nproc)
  '';

  installPhase = ''
    make GLEW_DEST="$out" install.all

    cp "$out/include/GL/glew.h" "$out/include/GL/glewmx.h"
    cp "$out/include/GL/glxew.h" "$out/include/GL/glxewmx.h"
    cp "$out/include/GL/wglew.h" "$out/include/GL/wglewmx.h"

    rm -r "$out/bin"
    rm "$out/lib/libGLEW.so"
    rm "$out/lib/libGLEW.a"
    rm "$out/lib/pkgconfig/glew.pc"

    chmod 0755 "$out"/lib/libGLEW*.so.${baseVersion}
  ''; 
}
