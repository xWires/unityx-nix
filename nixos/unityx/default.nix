{ config, pkgs, lib, ... }:

{
  options = {
    services.desktopManager.unityx = {
      enable = lib.mkEnableOption "UnityX Desktop Environment";
    };
  };

  config = lib.mkIf config.services.desktopManager.unityx.enable {
    environment.systemPackages = with pkgs; [
      unityxPkgs.unityx
    ];

    services.displayManager.sessionPackages = with pkgs; [
      unityxPkgs.unityx
    ];
  };
}
