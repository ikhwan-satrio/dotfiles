{ ... }: {

  flake.nixosModules.services =
    {
      inputs,
      pkgs,
      lib,
      self,
      ...
    }:
    {
      services = {
        edgepad.enable = true;
        playerctld.enable = true;

        autorandr.enable = true;
        ollama = {
          enable = true;
          package = pkgs.ollama-vulkan;
        };

        fstrim = {
          enable = true;
          interval = "weekly";
        };

        irqbalance.enable = true;

        # Display Manager
        displayManager = {
          sddm = {
            enable = false;
            theme = "pixie";

            package = pkgs.kdePackages.sddm;

            # Required dependencies for Qt6 themes
            extraPackages = [
              pkgs.kdePackages.qtsvg
              pkgs.kdePackages.qtdeclarative
              pkgs.kdePackages.qt5compat
            ];

            settings = {
              Theme = {
                CursorSize = 24;
              };
            };
          };
          ly.enable = true;
        };

        # X Server configuration
        xserver = {
          enable = true;
          videoDrivers = [
            "modesetting"
            "displaylink"
          ];

          xkb = {
            layout = "us";
            variant = "";
          };
        };

        gnome = {
          gnome-keyring.enable = true;
        };

        # Desktop services

        avahi = {
          enable = true;
          nssmdns4 = true;
          openFirewall = true;
        };
        printing = {
          enable = true;
          drivers = with pkgs; [ hplip ];
        };
        udisks2.enable = true;
        gvfs.enable = true;
        flatpak.enable = true;

        # Power management
        power-profiles-daemon.enable = false;
        tuned.enable = true;
        upower.enable = true;

        # Audio
        pipewire = {
          enable = true;
          alsa.enable = true;
          alsa.support32Bit = true;
          pulse.enable = true;
          wireplumber.enable = true;
        };
      };
      systemd.services.displaylink-server = {
        enable = true;
        requires = [ "systemd-udevd.service" ];
        after = [ "systemd-udevd.service" ];
        wantedBy = [ "multi-user.target" ];
        serviceConfig = {
          Type = "simple";
          ExecStart = "${pkgs.displaylink}/bin/DisplayLinkManager";
          User = "root";
          Group = "root";
          Restart = "always";
          RestartSec = 5;
        };
      };

    };
}
