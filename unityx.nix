{
	stdenv,
	pkgs,
	libunity,
	nux,
	plotinus,
	windowck-plugin,
}:

stdenv.mkDerivation {
	pname = "unityx";
	version = "10.0.0";

	src = pkgs.fetchFromGitLab {
		owner = "ubuntu-unity";
		repo = "unity-x/unityx";
		rev = "2642726dba170fadf0e90bef5a75948085355754";
		hash = "sha256-RCTYRCzDB3eNyZqU/MBvydKQCbQpYqFDYUTZCUa6boM=";
	};

	patches = [
	  ./unityx-bamf_name.patch
		./unityx-includes.patch
		./unityx-xsession-location.patch
	];

	nativeBuildInputs = with pkgs; [
		cmake
		pkg-config
	];

	buildInputs = with pkgs; [
		appstream-glib
		bamf
		boost177
		cairo
		dee
		geis
		glib
		gtk3
		json-glib
		libdbusmenu
		libindicator-gtk3
		libnotify
		libsigcxx
		libstartup_notification
		libunity
		nemo
		networkmanagerapplet
		nux
		plotinus
		python313Packages.psutil
		python313Packages.pydbus
		python313Packages.pyyaml
		windowck-plugin
		xfce.xfce4-panel
		xorg.libX11
		xorg.libXfixes
		xorg.libXi
		xorg.libXrender
		zeitgeist
	];

	cmakeFlags = [
	  # "-DCMAKE_CXX_STANDARD=11"
	  # "-DCMAKE_CXX_STANDARD_REQUIRED=ON"
	  # "-DCMAKE_CXX_EXTENSIONS=OFF"
	  "-DGSETTINGS_LOCALINSTALL=ON"
	];

	buildPhase = ''
		make -j$(nproc)
	'';

	postInstall = ''
    substituteInPlace $out/bin/unityx \
      --replace-fail "bamf_name" "\"${pkgs.bamf}/libexec/bamf/bamfdaemon\""
	'';
}
