# Unico posto in cui si scelgono le applicazioni (NixOS + Home Manager).
{
  env = {
    TERMINAL = "kitty";
    BROWSER = "brave-origin";
    FILEMANAGER = "thunar";
    EDITOR = "nvim";
    LAUNCHER = "wofi --show drun";
    MENU = "wofi --dmenu";
    LOCKSCREEN = "hyprlock";
    BAR = "waybar";
    WALLPAPER = "hyprpaper";
    MIXER = "pavucontrol";
    BLUETOOTH_MANAGER = "blueman-manager";
    SYSMONITOR = "btop";
    NETWORK_TUI = "nmtui";
  };

  # file .desktop per le associazioni MIME (da cambiare insieme a env)
  desktop = {
    browser = "brave-origin.desktop";
    fileManager = "thunar.desktop";
    image = "qimgv.desktop";
    media = "mpv.desktop";
    pdf = "org.pwmt.zathura.desktop";
  };
}
