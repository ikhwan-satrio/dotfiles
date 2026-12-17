{ inputs, pkgs, ... }:

{
  imports = [ inputs.edgepad.homeManagerModules.default ];

  services.edgepad = {
    enable = true;
    sliders = [
      {
        zone = "left";
        up.key = "KEY_VOLUMEUP";
        down.key = "KEY_VOLUMEDOWN";
      }
      {
        zone = "right";
        up = [
          "${pkgs.brightnessctl}/bin/brightnessctl"
          "--class=backlight"
          "set"
          "+5%"
        ];
        down = [
          "${pkgs.brightnessctl}/bin/brightnessctl"
          "--class=backlight"
          "set"
          "5%-"
        ];
      }
    ];
    gestures = [
      {
        zone = "left";
        direction = "tap";
        action.key = "KEY_MUTE";
      }
    ];
  };
}
