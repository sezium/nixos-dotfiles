{ pkgs, ... }: {

  home.packages = with pkgs; [

    # System / terminal utilities
    fastfetch
    btop
    tree
    unzip
    zip
    unrar
    wget
    killall
    perf
    jq 
    entr # used to run a command after a file changes
    lazygit
    file
    gdb
    tldr
    bc

    # Screenshot
    grim 
    slurp

    # Search / navigation / CLI tools
    fd
    fzf
    ripgrep
    zoxide

    # Development tools
    git
    gh
    gcc
    ninja
    cmake
    gnumake
    bear
    neovim

    cargo
    rustc
    rusty-man

    appimage-run

    # Terminal / shell customization
    kitty
    oh-my-posh

    # Audio / sound
    wiremix
    pavucontrol
    playerctl

    # Image / drawing / notes
    xournalpp
    prismlauncher

    #browser
    brave

    # File manager / XFCE tools
    xfconf
    thunar
    thunar-volman
    thunar-archive-plugin
    thunar-dropbox-plugin
    tumbler
    gvfs

    # Browser / web

    # Documents / office
    libreoffice
    zathura

    # Media (video / image / audio)
    mpv
    qimgv

    # Wayland / Hyprland utilities
    hyprpaper
    waybar
    wofi
    wl-clipboard
    wf-recorder
    brightnessctl

    # File sharing / network
    localsend

    # Wine
    wine64
    winetricks

  ];

}
