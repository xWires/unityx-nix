let
	nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-25.05";
	pkgs = import nixpkgs { config = {}; overlays = []; };
in
rec {
	glewmx = pkgs.callPackage ./glewmx.nix { };
	libunity = pkgs.callPackage ./libunity.nix { };
	nux = pkgs.callPackage ./nux.nix { inherit glewmx; };
	plotinus = pkgs.callPackage ./plotinus.nix { };
	unityx = pkgs.callPackage ./unityx.nix { inherit libunity; inherit nux; inherit plotinus; inherit windowck-plugin; };
	windowck-plugin = pkgs.callPackage ./windowck-plugin.nix { };
}
