{
  lib,
  pkgs,
  inputs,
  ...
}: {
  programs.kitty = {
    enable = true;
    settings = {
      font_family = "CaskaydiaCove Nerd Font Mono";
      enable_audio_bell = false;

      # Rosé Pine Palette
      background = "#191724";
      foreground = "#e0def4";
      selection_background = "#403d52";
      selection_foreground = "#e0def4";
      url_color = "#c4a7e7";
      cursor = "#524f67";

      # Standard Colors
      color0 = "#26233a"; # Surface
      color1 = "#eb6f92"; # Love
      color2 = "#31748f"; # Pine
      color3 = "#f6c177"; # Gold
      color4 = "#9ccfd8"; # Foam
      color5 = "#c4a7e7"; # Iris
      color6 = "#ebbcba"; # Rose
      color7 = "#e0def4"; # Text

      # Bright Colors
      color8 = "#6e6a86"; # Muted
      color9 = "#eb6f92"; # Love
      color10 = "#31748f"; # Pine
      color11 = "#f6c177"; # Gold
      color12 = "#9ccfd8"; # Foam
      color13 = "#c4a7e7"; # Iris
      color14 = "#ebbcba"; # Rose
      color15 = "#e0def4"; # Text

      # Tab Bar
      active_tab_background = "#26233a";
      active_tab_foreground = "#e0def4";
      inactive_tab_background = "#191724";
      inactive_tab_foreground = "#6e6a86";

      cursor_shape = "block";
      shell_integration = "no-cursor";
    };
  };
}
