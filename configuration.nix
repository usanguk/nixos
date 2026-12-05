{ config, lib, pkgs, ... }:

{
  imports =
    [
	./sys/hardware-configuration.nix
	./sys/boot.nix
	./sys/zram.nix
	./sys/network.nix
	./DE/XFCE/default.nix
    ];

  time.timeZone = "America/Fortaleza";

   users.users.akemi = {
     isNormalUser = true;
     extraGroups = [ "wheel" ]; 
     packages = with pkgs; [
       tree
    ];
  };

  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes"];
  
  nixpkgs.config.allowUnfree = true;

  services.flatpak.enable = true;

  system.stateVersion = "26.05";
}

