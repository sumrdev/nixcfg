{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    ../../modules/programs/fish.nix
    ../../modules/programs/git.nix
    ../../modules/programs/jujutsu.nix
    ../../modules/programs/kitty.nix
    ../../modules/programs/nvf/nvim.nix
    ../../modules/programs/plasma.nix
    ../../modules/programs/spicetify.nix
    ../../modules/programs/obs-studio.nix
    ../../modules/programs/tmux.nix
    ../../modules/programs/zen-browser.nix
    ../../modules/programs/zoxide.nix
    inputs.zen-browser.homeModules.twilight
    inputs.spicetify-nix.homeManagerModules.default
    inputs.vicinae.homeManagerModules.default
    inputs.nvf.homeManagerModules.default
  ];
  home = {
    packages = with pkgs; [
      wget
      wl-clipboard
      fastfetch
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
      cavasik
    ];

    username = "ms";
    homeDirectory = "/home/ms";

    stateVersion = "26.05";
  };
  programs = {
    vicinae.enable = true;
    fzf = {
      enable = true;
      enableFishIntegration = true;
    };
    cava.enable = true;
  };
}
