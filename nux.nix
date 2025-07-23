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

	src = pkgs.fetchFromGitLab {
		owner = "ubuntu-unity";
		repo = "unity-x/nux";
		rev = "a1cd0bd379000ab8aa159aec48dfae87edb6ad9f";
		hash = "sha256-L2qUwGP2AiIKu5gyOMO++F1qFO5e+zCBvFAB8HVZ8tg=";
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
		mkdir m4
		cp ${ac_doxygen_m4} m4/ac_doxygen.m4
		cp ${gcov_m4} m4/gcov.m4
		
		./autogen.sh --prefix=$out --enable-examples=no --enable-tests=no --enable-gputests=no
	'';

	buildPhase = ''
		make -j$(nproc)
	'';
}
