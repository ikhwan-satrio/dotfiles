{
  perSystem =
    { pkgs, ... }:
    {
      packages.optimusic = pkgs.callPackage ../pkgs/optimusic.nix { };
    };
}
