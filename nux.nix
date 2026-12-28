{
  stdenv,
  pkgs,
  glewmx,
}:

let
  ac_doxygen_m4 = pkgs.fetchurl {
    url = "https://git.launchpad.net/nux/plain/m4/ac_doxygen.m4?id=736e4b477f1168ef3ca7e7ad7e2ccc7e2972ec21";
    hash = "sha256-jKIp9Qou0o/H4fv5vlPfSv0qxZQpPlFMBadpglWKpp4=";
  };

  gcov_m4 = pkgs.fetchurl {
    url = "https://git.launchpad.net/nux/plain/m4/gcov.m4?id=736e4b477f1168ef3ca7e7ad7e2ccc7e2972ec21";
    hash = "sha256-huCKW3D6Hn6NXSf7L6QeufoOgslsAvFjvhDf6SMSGMc=";
  };
in
stdenv.mkDerivation {
  pname = "nux";
  version = "1.0.0";

  src = pkgs.fetchgit {
    url = "https://gitlab.com/ubuntu-unity/unity/nux.git";
    rev = "2c1878a8dae9c63ccc1efb9fad0943d14fe782a6";
    hash = "sha256-T8ulZrVmuaYiSVYPeRiiSoRBFYWm3mFGgyEbgHBah8Y=";
  };

  nativeBuildInputs = with pkgs; [
    curl
    gnome-common
    libtool
    pkg-config
    quilt
    which
  ];

  buildInputs = with pkgs; [
    boost
    cairo
    gdk-pixbuf
    geis
    glewmx
    glib
    ibus
    icu
    libGL
    libGLU
    libsigcxx_2_0
    libx11
    libxcomposite
    libxdamage
    libxinerama
    libxxf86vm
    pango
    pciutils
    pcre2
  ];

  propagatedBuildInputs = with pkgs; [
    glewmx
    libGLU
    libx11
    libxcomposite
    libxdamage
    libxinerama
    libxxf86vm
    pcre2
  ];

  configurePhase = ''
    export QUILT_PATCHES=debian/patches
    quilt push -a
    
    ./autogen.sh
    ./configure --prefix=$out
  '';

  buildPhase = ''
    make -j$(nproc)
  '';

  installPhase = ''
    make install
  '';
}
