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
		url = "https://git.launchpad.net/ubuntu/+source/nux";
		rev = "04631bbdb2b3401ffa8f2c3fc8c178316a4f5c50";
		hash = "sha256-vL2ALFdU7uGnnXF+pCETRhiO3NCjnsYbN4RA7sLfmMQ=";
	};

	nativeBuildInputs = with pkgs; [
		curl
		gnome-common
		libtool
		pkg-config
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
		libGL
		libGLU
		libsigcxx
		pango
		pciutils
		pcre
		xorg.libX11
		xorg.libXcomposite
		xorg.libXdamage
		xorg.libXinerama
		xorg.libXxf86vm
	];

	propagatedBuildInputs = with pkgs; [
		glewmx
		libGLU
		pcre
		xorg.libX11
		xorg.libXcomposite
		xorg.libXdamage
		xorg.libXinerama
		xorg.libXxf86vm
	];

	configurePhase = ''
		patch -p1 < debian/patches/no-Werror.patch
		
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
