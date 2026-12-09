{ config, pkgs, lib, ... }: {
 

  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.desktopManager.xterm.enable = false;
  services.printing.enable = false;
 
  services.xserver.excludePackages = with pkgs; [
    xterm
  ];

  programs.thunar = {
    enable = true;
    plugins = with pkgs; [
      thunar-archive-plugin
    ];
  };

  environment.systemPackages = with pkgs; [
    xfce4-docklike-plugin
    xarchiver
  ];

  environment.xfce.excludePackages = with pkgs; [
  parole
  ristretto
  mousepad
  xfce4-taskmanager
  xfce4-appfinder
  ];
}
