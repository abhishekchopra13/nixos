{ config, pkgs, ... }:

{
  home.username = "darklight13";
  home.homeDirectory = "/home/darklight13";

  xresources.properties = {
    "Xcursor.size" = 16;
    "Xft.dpi" = 172;
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Abhishek Chopra";
        email = "abhishekchopra13@hotmail.com";
      };
    };
  };
  programs.tmux.mouse = true;
  home.packages = with pkgs; [
    fastfetch
    zip
    xz
    unzip
    p7zip
    ripgrep
    jq
    yq-go
    eza # FIXED: Swapped removed 'exa' for modern 'eza'
    fzf
    mtr
    iperf3
    dnsutils
    ldns
    aria2
    socat
    nmap
    ipcalc
    cowsay
    file
    which
    tree
    gnused
    gnutar
    gawk
    zstd
    gnupg
    nix-output-monitor
    hugo
    glow
    iotop
    iftop
    strace
    ltrace
    lsof
    sysstat
    lm_sensors
    pciutils
    usbutils
  ];

  home.sessionVariables = {
    EDITOR = "vim";
    VISUAL = "vim";
  };

  home.stateVersion = "23.05";
  programs.home-manager.enable = true;
}

