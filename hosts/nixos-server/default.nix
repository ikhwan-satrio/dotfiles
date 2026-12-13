{ self, inputs, ... }:
let
  system = "x86_64-linux";
in
{
  flake.nixosConfigurations.nixos-server = inputs.nixpkgs.lib.nixosSystem {
    inherit system;
    specialArgs = { inherit self inputs system; };
    modules = [
      self.nixosModules.server
      /etc/nixos/hardware-configuration.nix
      {
        networking.hostName = "nixos-server";
      }
    ];
  };
}
