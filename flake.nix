{
  inputs = {
    nixpkgs.url = "https://github.com/NixOS/nixpkgs/tarball/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [ "x86_64-linux" ];
    in {
      packages = forAllSystems (system:
        let pkgs = nixpkgs.legacyPackages.${system};
        in import ./. { inherit pkgs; }
      );

      overlays = forAllSystems (system:
        let pkgs = nixpkgs.legacyPackages.${system};
        in final: prev: { unityxPkgs = import ./. { inherit pkgs; }; }
      );

      nixosModules = forAllSystems (system:
        import ./nixos { overlay = self.overlays.${system}; }
      );
    };
}
