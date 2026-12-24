{ pkgs, inputs, ... }: {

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
    brave-origin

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
    wofi
    wl-clipboard
    wf-recorder
    brightnessctl

    # File sharing / network
    localsend

    # Wine
    wine64
    winetricks

  ] ++ [
    # "systeminfo" fa eseguire lspci a Hyprland, che si blocca al primo click
    # sui workspace: "status" da' lo stesso configProvider senza bloccare.
    (inputs.nixpkgs-waybar.legacyPackages.${pkgs.stdenv.hostPlatform.system}.waybar.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        substituteInPlace src/modules/hyprland/backend.cpp \
          --replace-fail 'getSocket1Reply("systeminfo")' 'getSocket1Reply("status")'
      '';
    }))
  ];

}
