{ config, lib, apps, ... }:

let
  cfg = config.myHyprland;
  toLua = lib.generators.toLua { };

  # monitor di riserva, valido su qualsiasi host
  monitors = cfg.monitors ++ [
    { output = ""; mode = "preferred"; position = "auto"; scale = 1.0; }
  ];

  luaFiles = [ "env" "settings" "animations" "binds" "autostart" "theme" ];
in
{
  options.myHyprland = {
    monitors = lib.mkOption {
      type = lib.types.listOf lib.types.attrs;
      default = [ ];
      description = "Monitor specifici dell'host (argomenti di hl.monitor).";
    };
    env = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = { };
      description = "Variabili d'ambiente specifiche dell'host o della GPU.";
    };
    extraLua = lib.mkOption {
      type = lib.types.lines;
      default = "";
      description = "Lua aggiuntivo per questo host.";
    };
  };

  config = {
    wayland.windowManager.hyprland = {
      enable = true;
      # pacchetto e portal arrivano dal modulo NixOS programs.hyprland
      package = null;
      portalPackage = null;
    };

    home.sessionVariables = apps.env;

    xdg.configFile = {
      "hypr/hyprland.lua".source = ./hyprland/hyprland.lua;

      "hypr/vars.lua".text = "return " + toLua {
        env = apps.env;
        scriptsDir = config.myPaths.scripts;
        screenshotsDir = config.myPaths.screenshots;
      };

      "hypr/host.lua".text = lib.concatStringsSep "\n" (
        map (m: "hl.monitor(${toLua m})") monitors
        ++ lib.mapAttrsToList (n: v: "hl.env(${toLua n}, ${toLua v})") cfg.env
        ++ [ cfg.extraLua ]
      );
    } // lib.listToAttrs (map (n: {
      name = "hypr/${n}.lua";
      value.source = ./hyprland/lua + "/${n}.lua";
    }) luaFiles);
  };
}
