{
  lib,
  pkgs,
  inputs,
  ...
}: {
  imports = [
    ../../modules/programs/hyprlock.nix
    ../../modules/programs/fish.nix
    ../../modules/programs/git.nix
    ../../modules/programs/jujutsu.nix
    ../../modules/programs/kitty.nix
    ../../modules/programs/nvf/nvim.nix
    ../../modules/programs/spicetify.nix
    ../../modules/programs/obs-studio.nix
    ../../modules/programs/tmux.nix
    ../../modules/programs/waybar/waybar.nix
    ../../modules/programs/zen-browser.nix
    ../../modules/programs/zoxide.nix
    ../../modules/services/hyprpaper.nix
    ../../modules/wayland/hyprland.nix
    inputs.zen-browser.homeModules.twilight
    inputs.spicetify-nix.homeManagerModules.default
    inputs.vicinae.homeManagerModules.default
    inputs.nvf.homeManagerModules.default
  ];
  home = {
    packages = with pkgs; [
      wget
      wl-clipboard
      hyprshot
      hyprpicker
      fastfetch
      proton-vpn
      wireguard-tools
      ripgrep
      gowall
      vesktop
      jujutsu

      prismlauncher
      tree

      python3
      neovim
      pavucontrol
      nautilus
      yaak
      openvpn
    ];

    username = "ms";
    homeDirectory = "/home/ms";

    stateVersion = "26.05";
  };
  wayland.windowManager.hyprland.settings.monitor = lib.mkForce [
    {
      output = "DP-2";
      mode = "2560x1440@360";
      position = "0x0";
      scale = 1;
    }
    {
      output = "HDMI-A-1";
      mode = "1920x1080@240";
      position = "2560x-200";
      scale = 1;
      transform = 3;
    }
    {
      output = "DP-4";
      disabled = true;
    }
  ];

  # wayland.windowManager.hyprland.settings.input.kb_options = lib.mkForce "grp:alt_shift_toggle";

  programs = {
    vicinae.enable = true;
    fzf = {
      enable = true;
      enableFishIntegration = true;
    };
    cava.enable = true;
    cavalier.enable = true;
  };
}
