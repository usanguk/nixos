{
  pkgs,
  ...
}:
{

  home.packages = with pkgs; [

    #system tools
    btrfs-progs
    nixpkgs-fmt
    alsa-utils
    gcc

    #DE
    xarchiver
    xfce4-docklike-plugin

    #terminal
    fastfetch
    pfetch
    git
    curl
    wget
    unzip
    btop

    #fonts
    nerd-fonts.adwaita-mono
    nerd-fonts.symbols-only
    nerd-fonts.victor-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji

    #games
    gamemode
    steam
    steam-run
    hydralauncher
    wineWow64Packages.stable
    winetricks
    heroic
    openmw

    # internet
    vesktop
    element-desktop
    
    # ide
    neovim
  ];

}
