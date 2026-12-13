{ ... }: {

  flake.nixosModules.virtualization =
    {
      inputs,
      pkgs,
      lib,
      self,
      ...
    }:
    {
      virtualisation = {
        spiceUSBRedirection.enable = true;
        containers = {
          enable = true;
          registries.settings = {
            unqualified-search-registries = [ "docker.io" ];
          };
        };
        libvirtd = {
          enable = true;
          qemu = {
            package = pkgs.qemu_kvm;
            runAsRoot = true;
          };
        };
        waydroid = {
          enable = true;
          package = pkgs.waydroid-nftables;
        };
        podman = {
          enable = true;
          dockerSocket.enable = true;
          dockerCompat = true;
          defaultNetwork.settings.dns_enabled = true;
        };
      };

    };
}
