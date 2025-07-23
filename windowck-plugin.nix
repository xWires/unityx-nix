{
	stdenv,
	pkgs,
}:

stdenv.mkDerivation {
	pname = "windowck-plugin";
	version = "1.0.0";

	src = pkgs.fetchFromGitLab {
		owner = "ubuntu-unity";
		repo = "unity-x/unityx";
		rev = "2642726dba170fadf0e90bef5a75948085355754";
		hash = "sha256-RCTYRCzDB3eNyZqU/MBvydKQCbQpYqFDYUTZCUa6boM=";
	};

	sourceRoot = "source/unityx/windowck-plugin";

	nativeBuildInputs = with pkgs; [
		pkg-config
		xfce.xfce4-dev-tools
	];

	buildInputs = with pkgs; [
		gtk3
		libwnck
		xfce.libxfce4ui
		xfce.xfce4-panel
		xfce.xfconf
		xorg.libX11
	];

	configurePhase = ''
		./autogen.sh --prefix=$out
	'';

	buildPhase = ''
		make -j$(nproc)
	'';
}
