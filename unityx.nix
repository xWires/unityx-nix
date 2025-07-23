{
	stdenv,
	pkgs,
	nux,
	plotinus,
	unity-misc,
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

	nativeBuildInputs = [
		pkgs.cmake
		pkgs.pkg-config
	];

	buildInputs = with pkgs; [
		appstream-glib
		bamf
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
		nemo
		networkmanagerapplet
		nux
		plotinus
		unity-misc
		windowck-plugin
		xfce.xfce4-panel
		xorg.libX11
		xorg.libXfixes
		xorg.libXi
		xorg.libXrender
		zeitgeist
	];
}
