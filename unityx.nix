{
	stdenv,
	pkgs,
	lib,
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
	  ./unityx-desktop-type.patch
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
		windowck-plugin
		xfce.xfce4-panel
		xorg.libX11
		xorg.libXfixes
		xorg.libXi
		xorg.libXrender
		zeitgeist
	];

	cmakeFlags = [
	  "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
	  "-DGSETTINGS_LOCALINSTALL=ON"
	];

	buildPhase = ''
		make -j$(nproc)
	'';

	postInstall = ''
    substituteInPlace $out/bin/unityx \
      --replace-fail "bamf_name" "\"${pkgs.bamf}/libexec/bamf/bamfdaemon\""

    wrapProgram $out/bin/unityx \
      --set PATH ${lib.makeBinPath [
        pkgs.python313Packages.psutil
    		pkgs.python313Packages.pydbus
    		pkgs.python313Packages.pyyaml
      ]}
	'';

	passthru = {
	  providedSessions = [ "unityx" ];
	};
}
