{ config, ... }:

let
  terminal = "ghostty.desktop";
  browser = "firefox.desktop";
  filepicker = "yazi.desktop";
  editor = "neovim.desktop";
  imageViewer = "swappy.desktop";
  videoPlayer = "mpv.desktop";
in
{
  xdg = {
    enable = true;

    userDirs = {
      enable = true;
      createDirectories = true;
      desktop = "${config.home.homeDirectory}/Desktop";
      documents = "${config.home.homeDirectory}/Documents";
      download = "${config.home.homeDirectory}/Downloads";
      music = "${config.home.homeDirectory}/Music";
      pictures = "${config.home.homeDirectory}/Pictures";
      videos = "${config.home.homeDirectory}/Videos";
    };

    terminal-exec = {
      enable = true;
      settings = {
        default = [ terminal ];
      };
    };

    mimeApps = {
      enable = true;
      defaultApplications = {
        # File manager
        "inode/directory" = [ filepicker ];

        # Text editor
        "text/plain" = [ editor ];
        "text/markdown" = [ editor ];
        "text/x-python" = [ editor ];
        "text/x-shellscript" = [ editor ];
        "application/javascript" = [ editor ];
        "application/json" = [ editor ];

        # Web browser
        "text/html" = [ browser ];
        "x-scheme-handler/http" = [ browser ];
        "x-scheme-handler/https" = [ browser ];
        "x-scheme-handler/about" = [ browser ];
        "x-scheme-handler/unknown" = [ browser ];
        "x-scheme-handler/chrome" = [ browser ];
        "application/x-extension-htm" = [ browser ];
        "application/x-extension-html" = [ browser ];
        "application/x-extension-shtml" = [ browser ];
        "application/xhtml+xml" = [ browser ];
        "application/x-extension-xhtml" = [ browser ];
        "application/x-extension-xht" = [ browser ];

        # Images
        "image/png" = [ imageViewer ];
        "image/jpeg" = [ imageViewer ];
        "image/gif" = [ imageViewer ];

        # Video
        "video/mp4" = [ videoPlayer ];
        "video/x-matroska" = [ videoPlayer ];
        "video/webm" = [ videoPlayer ];
        "video/quicktime" = [ videoPlayer ];
        "video/x-msvideo" = [ videoPlayer ];
      };

      associations.added = {
        "image/png" = [
          "org.gnome.Loupe.desktop"
          imageViewer
        ];
        "text/plain" = [
          editor
          "org.gnome.gedit.desktop"
        ];
        "video/mp4" = [ videoPlayer ];
        "video/x-matroska" = [ videoPlayer ];
        "video/webm" = [ videoPlayer ];
      };
    };
  };
}
