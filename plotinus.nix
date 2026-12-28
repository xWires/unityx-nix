{
  stdenv,
  pkgs,
}:

stdenv.mkDerivation {
  pname = "plotinus";
  version = "1.0.0";

  src = pkgs.fetchFromGitLab {
    owner = "ubuntu-unity";
    repo = "unity-x/unityx";
    rev = "2642726dba170fadf0e90bef5a75948085355754";
    hash = "sha256-RCTYRCzDB3eNyZqU/MBvydKQCbQpYqFDYUTZCUa6boM=";
  };

  sourceRoot = "source/unityx/plotinus";

  nativeBuildInputs = with pkgs; [
    cmake
    pkg-config
  ];

  buildInputs = with pkgs; [
    gtk3
    vala
  ];

  cmakeFlags = [
    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
  ];
}
