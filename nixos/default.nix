{ overlay }:

{
  nixpkgs.overlays = [ overlay ];
  nixpkgs.config.permittedInsecurePackages = [
    "python-2.7.18.12"
  ];
}
