{ self, inputs, ... }:
let
  system = "x86_64-linux";
  hardwareConfig =
    if builtins.pathExists /mnt/etc/nixos/hardware-configuration.nix then
      /mnt/etc/nixos/hardware-configuration.nix
    else
      /etc/nixos/hardware-configuration.nix;
in
{
  flake.nixosConfigurations.nixos-server = inputs.nixpkgs.lib.nixosSystem {
    inherit system;
    specialArgs = { inherit self inputs system; };
    modules = [
      self.nixosModules.server
      hardwareConfig
      {
        networking.hostName = "nixos-server";
      }
    ];
  };
}
