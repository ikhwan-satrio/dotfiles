{ ... }:

{
  flake.nixosModules.server =
    { pkgs, ... }:
    {
      boot.loader = {
        efi.canTouchEfiVariables = true;
        grub = {
          enable = true;
          device = "nodev";
          efiSupport = false;
        };
      };

      networking.firewall.allowedTCPPorts = [
        22
        2222
      ];

      services.openssh = {
        enable = true;
        settings = {
          PasswordAuthentication = true;
          PermitRootLogin = "no";
        };
      };

      virtualisation = {
        docker = {
          enable = true;
          autoPrune = {
            enable = true;
            dates = "weekly";
          };
        };
        oci-containers.backend = "docker";
      };

      users.users.wanto = {
        isNormalUser = true;
        description = "wanto";
        shell = pkgs.fish;
        extraGroups = [
          "wheel"
          "docker"
        ];
      };

      programs.fish.enable = true;

      environment.systemPackages = with pkgs; [
        curl
        docker-compose
        git
        htop
        tmux
        wget
        neovim
      ];

      time.timeZone = "Asia/Jakarta";
      i18n.defaultLocale = "en_US.UTF-8";

      nix = {
        settings = {
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          trusted-users = [
            "root"
            "wanto"
          ];
        };
        gc = {
          automatic = true;
          dates = "weekly";
          options = "--delete-older-than 7d";
        };
      };

      nixpkgs.config.allowUnfree = true;

      system.stateVersion = "27.05";
    };
}
