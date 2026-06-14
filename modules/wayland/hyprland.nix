{
  lib,
  pkgs,
  ...
}: {
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    xwayland.enable = true;

    settings = {
      monitor = [
        {
          output = "DP-2";
          mode = "1920x1080@360";
          position = "0x0";
          scale = 1;
        }
        {
          output = "HDMI-A-1";
          mode = "1920x1080@240";
          position = "1080x-200";
          scale = 1;
          transform = 3;
        }
      ];
      animation = [
        {
          leaf = "global";
          enabled = false;
        }
      ];

      on = {
        _args = [
          "hyprland.start"
          (pkgs.lib.generators.mkLuaInline ''
            function()
              hl.exec_cmd("waybar")
              hl.exec_cmd("vicinae server")
            end
          '')
        ];
      };

      config = {
        general = {
          gaps_in = 0;
          gaps_out = 2;
          border_size = 2;
          layout = "dwindle";
          "col.active_border" = "rgba(817B97ff)";
          "col.inactive_border" = "rgba(00000000)";
        };
        decoration = {
          rounding = 8;
          active_opacity = 0.8;
          inactive_opacity = 0.8;
          blur = {
            enabled = true;
            size = 4;
            passes = 2;
            vibrancy = 0.1696;
          };
        };

        input = {
          kb_layout = "us,dk";
          # kb_options = "grp:alt_shift_toggle";
          repeat_rate = 55;
          repeat_delay = 225;
          follow_mouse = 1;
          sensitivity = 0;
          touchpad = {
            natural_scroll = true;
          };
        };
      };

      bind = let
        mkBind = key: lua: {
          _args = [
            key
            (lib.generators.mkLuaInline lua)
          ];
        };
        mkBindR = key: lua: rules: {
          _args = [
            key
            (lib.generators.mkLuaInline lua)
            rules
          ];
        };
        mkBindCmd = key: cmd: mkBind key "hl.dsp.exec_cmd(${builtins.toJSON cmd})";
      in [
        # Apps
        (mkBindCmd "SUPER + B" "zen-twilight")
        (mkBindCmd "SUPER + T" "kitty")
        (mkBindCmd "SUPER + D" "vesktop")
        (mkBindCmd "SUPER + R" "vicinae toggle")
        (mkBindCmd "SUPER + L" "hyprlock")

        # Window management
        (mkBind "SUPER + F" "hl.dsp.window.fullscreen({ action = \"toggle\" })")
        (mkBind "SUPER + C" "hl.dsp.window.close()")
        (mkBind "SUPER + M" "hl.dsp.exit()")
        (mkBind "SUPER + V" "hl.dsp.window.float({ action = \"toggle\" })")

        # Workspaces
        (mkBind "SUPER + 1" "hl.dsp.focus({ workspace = 1 })")
        (mkBind "SUPER + 2" "hl.dsp.focus({ workspace = 2 })")
        (mkBind "SUPER + 3" "hl.dsp.focus({ workspace = 3 })")
        (mkBind "SUPER + 4" "hl.dsp.focus({ workspace = 4 })")
        (mkBind "SUPER + 5" "hl.dsp.focus({ workspace = 5 })")
        (mkBind "SUPER + 6" "hl.dsp.focus({ workspace = 6 })")
        (mkBind "SUPER + 7" "hl.dsp.focus({ workspace = 7 })")
        (mkBind "SUPER + 8" "hl.dsp.focus({ workspace = 8 })")
        (mkBind "SUPER + 9" "hl.dsp.focus({ workspace = 9 })")
        (mkBind "SUPER + 0" "hl.dsp.focus({ workspace = 10 })")

        # Move to workspaces
        (mkBind "SUPER + SHIFT + 1" "hl.dsp.window.move({ workspace = 1 })")
        (mkBind "SUPER + SHIFT + 2" "hl.dsp.window.move({ workspace = 2 })")
        (mkBind "SUPER + SHIFT + 5" "hl.dsp.window.move({ workspace = 5 })")
        (mkBind "SUPER + SHIFT + 6" "hl.dsp.window.move({ workspace = 6 })")
        (mkBind "SUPER + SHIFT + 7" "hl.dsp.window.move({ workspace = 7 })")
        (mkBind "SUPER + SHIFT + 8" "hl.dsp.window.move({ workspace = 8 })")
        (mkBind "SUPER + SHIFT + 9" "hl.dsp.window.move({ workspace = 9 })")
        (mkBind "SUPER + SHIFT + 0" "hl.dsp.window.move({ workspace = 10 })")

        # Utilities
        (mkBindCmd "SUPER + SHIFT + S" "hyprshot --clipboard-only -m region")
        (mkBindCmd "SUPER + SHIFT + C" "hyprpicker -a")

        # Mouse
        (mkBindR "SUPER + mouse:272" "hl.dsp.window.drag()" {mouse = true;})
        (mkBindR "SUPER + mouse:273" "hl.dsp.window.resize()" {mouse = true;})
      ];
    };
  };
}
