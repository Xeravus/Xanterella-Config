{
  config,
  pkgs,
  lib,
  ...
}: {
  fileSystems = lib.mkDefault {
    "/" = {
      device = "/dev/disk/by-label/nixos";
      fsType = "ext4";
    };
    "/boot" = {
      device = "/dev/disk/by-label/boot";
      fsType = "vfat";
    };
  };
  imports = [
    ./../../modules
    ./../../profiles/boot/boot-crylia.nix
    ./../../profiles/essentials/essentials-crylia.nix
    ./../../profiles/desktops/gnome.nix
  ];
  networking = {
    hostName = "crylia";
  };
  system = {
    stateVersion = "25.11";
  };
}