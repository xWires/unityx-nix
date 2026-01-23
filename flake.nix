{
  inputs = {
    nixpkgs.url = "https://github.com/NixOS/nixpkgs/tarball/nixos-25.05";
  };

  outputs = { self, nixpkgs }:
    let
      forAllSystems = f: nixpkgs.lib.genAttrs [ "x86_64-linux" ] (system:
        f (import nixpkgs { inherit system; })
      );
    in {
      packages = forAllSystems (pkgs:
        import ./. { inherit pkgs; }
      );

      overlays = forAllSystems (pkgs:
        let
          unityxPkgs = import ./. { inherit pkgs; };
        in {
          default = final: prev: {
            unityx = unityxPkgs;
          };
        }
      );

      nixosModules = {
        default = import ./nixos { overlay = self.overlays.default; };
      };
    };
}
