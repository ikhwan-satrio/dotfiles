{ ... }: {

  flake.nixosModules.env =
    {
      inputs,
      pkgs,
      lib,
      self,
      ...
    }:
    {
      environment.sessionVariables = {
        WLR_DRM_NO_ATOMIC = "1";
        GTK_IM_MODULE = "fcitx";
        QT_IM_MODULE = "fcitx";
        XMODIFIERS = "@im=fcitx";

        FLAKE = "$HOME/nixos-wanto";
        STEEL_HOME = "$HOME/.steel";
        DXVK_FRAME_RATE = "60";
        VDPAU_DRIVER = "va_gl";
        __GLX_VENDOR_LIBRARY_NAME = "mesa";
        WLR_NO_HARDWARE_CURSORS = "1";
        LIBVA_DRIVER_NAME = "iHD";
        JAVA_HOME = "${pkgs.openjdk25}";
        LD_LIBRARY_PATH = "/run/current-system/sw/share/nix-ld/lib";
      };

      environment.variables = {
        TMPDIR = "/tmp";
        QT_QPA_PLATFORMTHEME = "qt6ct";
      };

    };
}
