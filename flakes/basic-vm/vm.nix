{ config, pkgs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users.abus = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];

    # initialPassword = "";
  };

  environment.systemPackages = with pkgs; [

  ];

  virtualisation.vmVariant = {
    virtualisation = {
      graphics = false;
    };
  };

  system.stateVersion = "26.11";
}
