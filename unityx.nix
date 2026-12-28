{
  stdenv,
  pkgs,
  lib,
  libunity,
  nux,
  plotinus,
  windowck-plugin,
}:

let
  pythonWithPackages = pkgs.python3.withPackages(ps: with ps; [
    psutil
    pydbus
    pygobject3
    pyyaml
  ]);
in
stdenv.mkDerivation {
  pname = "unityx";
  version = "10.0.0";

  src = pkgs.fetchFromGitLab {
    owner = "ubuntu-remixes";
    repo = "ubuntu-unity-archive/unity-x/unityx";
    rev = "2642726dba170fadf0e90bef5a75948085355754";
    hash = "sha256-RCTYRCzDB3eNyZqU/MBvydKQCbQpYqFDYUTZCUa6boM=";
  };

  patches = [
    ./unityx-bamf_name.patch
    ./unityx-desktop-type.patch
    ./unityx-includes.patch
    ./unityx-link-nux.patch
    ./unityx-xsession-location.patch
  ];

  nativeBuildInputs = with pkgs; [
    autoPatchelfHook
    cmake
    makeWrapper
    pkg-config
  ];

  buildInputs = with pkgs; [
    appstream-glib
    bamf
    boost178
    cairo
    dee
    geis
    glib
    gobject-introspection
    gtk3
    json-glib
    libappindicator-gtk3
    libdbusmenu
    libindicator-gtk3
    libnotify
    libsigcxx_2_0
    libstartup_notification
    libunity
    libx11
    libxfixes
    libxi
    libxrender
    nemo
    networkmanagerapplet
    nux
    plotinus
    pythonWithPackages
    windowck-plugin
    xfce4-panel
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

    # Fix for "ImportError: cannot import name Gio, introspection typelib not found"
    # https://github.com/NixOS/nixpkgs/issues/420899
    wrapProgram $out/bin/unityx \
      --set GI_TYPELIB_PATH "${pkgs.gtk3}/lib/girepository-1.0:${pkgs.at-spi2-atk}/lib/girepository-1.0:${pkgs.gdk-pixbuf}/lib/girepository-1.0:${pkgs.harfbuzz}/lib/girepository-1.0:${pkgs.pango.out}/lib/girepository-1.0:${pkgs.gobject-introspection}/lib/girepository-1.0:${pkgs.libappindicator-gtk3}/lib/girepository-1.0:${pkgs.libnotify}/lib/girepository-1.0"
  '';

  passthru = {
    providedSessions = [ "unityx" ];
  };
}
