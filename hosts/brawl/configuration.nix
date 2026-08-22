{
  inputs,
  pkgs,
  lib,
  ...
}: let
  key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIL2YjubFtWoAA7eHiaRrZ42MAGjWpIQNbNk8nkvRR/SA ms@blackout";
in {
  imports = [
    ./hardware-configuration.nix
    ../../modules/services/tailscale.nix
    ../../modules/programs/comma.nix
    inputs.home-manager.nixosModules.home-manager
  ];
  nixpkgs.config.allowUnfree = true;

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    kernel.sysctl."net.ipv4.ip_forward" = 1;

    initrd = {
      # Use the legacy initrd instead of systemd stage 1.
      systemd.enable = false;

      luks.devices."luks-d94cc1fb-71ee-4305-ada2-9409d4e1cacf".device = "/dev/disk/by-uuid/d94cc1fb-71ee-4305-ada2-9409d4e1cacf";

      availableKernelModules = [
        "r8169"
        "e1000e"
      ];

      secrets = {
        "/etc/ssh/ssh_host_ed25519_key" =
          lib.mkForce "/boot/initrd-ssh/ssh_host_ed25519_key";
      };

      network = {
        enable = true;

        udhcpc.enable = true;

        ssh = {
          enable = true;
          port = 2222;
          shell = "/bin/cryptsetup-askpass";

          authorizedKeys = [
            key
          ];

          hostKeys = [
            "/etc/ssh/ssh_host_ed25519_key"
          ];
        };
      };
    };
  };
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.ms = {
      imports = [
        ./home.nix
      ];
    };
    backupFileExtension = "bak";
    extraSpecialArgs = {inherit inputs;};
  };
  networking = {
    nat.enable = true;
    firewall.allowedUDPPorts = [51820];

    hostName = "brawl";
    networkmanager.enable = true;
    firewall = {
      enable = false;
      checkReversePath = "loose";
    };

    wg-quick.interfaces.protonvpn = {
      address = [
        "10.2.0.2/32"
      ];

      dns = [
        "10.2.0.1"
      ];

      privateKeyFile = "/etc/nixos/secrets/key";

      peers = [
        {
          publicKey = "A+M+tGj1r0fwJ1zscj3t93XEaskJmxU8GFlGcSCukFc=";

          allowedIPs = [
            "0.0.0.0/0"
          ];

          endpoint = "79.127.160.244:51820";
          persistentKeepalive = 25;
        }
      ];
    };
  };

  systemd.services."wg-quick-protonvpn".wantedBy = [
    "multi-user.target"
  ];

  time.timeZone = "Europe/Copenhagen";

  users.users.ms = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "audio"
    ];
    openssh.authorizedKeys.keys = [key];
    shell = pkgs.fish;
  };

  virtualisation.docker = {
    enable = true;
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };

  services = {
    envfs.enable = true;
    tailscale.enable = true;
    openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
      };
    };
  };

  programs = {
    fish = {
      enable = true;
      useBabelfish = true;
    };
    nix-ld.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };

  environment = {
    variables = {
      EDITOR = "nvim";
      NIXOS_OZONE_WL = 1;
    };
    systemPackages = with pkgs; [
      inputs.rose-pine-hyprcursor.packages.${stdenv.hostPlatform.system}.default
      gcc
      glibc
      sbctl
      libnatpmp
      ollama-cpu
    ];
  };
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = [
      "root"
      "ms"
    ];
  };
  system.stateVersion = "25.05"; # Did you read the comment?
}
