{
	stdenv,
	pkgs,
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

	buildInputs = with pkgs; [
		appstream-glib
		cairo
		cmake
		dee
		geis
		glib
		gtk3
		json-glib
		libnotify
		libstartup_notification
		nemo
		networkmanagerapplet
		# nux - https://gitlab.com/ubuntu-unity/unity-x/nux
		pkg-config
		xfce.xfce4-panel
		xorg.libX11
		xorg.libXfixes
		xorg.libXi
		xorg.libXrender
		zeitgeist
	];
}
