{
  stdenv,
  pkgs,
}:

let
  actualVersion = "7.1.4";
  extraVersion = "+19.04.20190319";
  ubuntuRel = "6build1";
  version = actualVersion + (builtins.replaceStrings ["+"] ["."] extraVersion);
in
stdenv.mkDerivation {
  pname = "libunity";
  inherit version;

  src = pkgs.fetchurl {
    url = "https://launchpad.net/ubuntu/+archive/primary/+files/libunity_${actualVersion}${extraVersion}.orig.tar.gz";
    hash = "sha256-VuyzgNdL90yroZPZ6K1rDIXM+e60YbyXMcK4Y24fFJI=";
  };

  sourceRoot = ".";

  patches = [
    (pkgs.fetchpatch {
      url = "https://gitlab.com/unity-for-arch/libunity/-/raw/d1e3c3b2016cda0e9ed41ae5ad6438a29d9b3185/0001_autoconf.patch";
      hash = "sha256-haB+T9fYDTe6LC52qz/CpQZgVQq2y3OojpOeYL409OE=";
    })

    (pkgs.fetchpatch {
      url = "https://gitlab.com/unity-for-arch/libunity/-/raw/d1e3c3b2016cda0e9ed41ae5ad6438a29d9b3185/libunity-ubuntu-patches.patch";
      hash = "sha256-GuFUpqPLlidwPtgXZz+P84JHi3iQSavavecCF7r+byc=";
    })
  ];

  nativeBuildInputs = with pkgs; [
    autoconf
    automake
    gobject-introspection
    intltool
    libtool
    pkg-config
    python3
    vala
  ];

  buildInputs = with pkgs; [
    dee
    gtk3
    libdbusmenu
  ];

  configurePhase = ''
    find -type f -name '*.py' -exec sed -i 's|^\(#!.*python$\)|\12|g' {} \+
    
    intltoolize -f
    autoreconf -vfi
    ./configure --prefix=$out --disable-static --enable-headless-tests PYTHON=python3
  '';

  buildPhase = ''
    make -j$(nproc)
  '';
}
