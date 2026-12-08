{
  lib,
  stdenv,
  fetchurl,
  dpkg,
  autoPatchelfHook,
  wrapGAppsHook3,
  gtk3,
  webkitgtk_4_1,
  libsoup_3,
  libayatana-appindicator,
  glib-networking,
  gdk-pixbuf,
  glib,
  dbus,
  cairo,
  pango,
  harfbuzz,
  gst_all_1,
}:

let
  gstPlugins = with gst_all_1; [
    gstreamer
    gst-plugins-base
    gst-plugins-good
    gst-plugins-bad
    gst-plugins-ugly
    gst-libav
  ];

  gstPluginPath = lib.makeSearchPath "lib/gstreamer-1.0" gstPlugins;
in
stdenv.mkDerivation rec {
  pname = "optimusic";
  version = "0.4.5";

  src = fetchurl {
    url = "https://github.com/ImCYMBIOT/optimusic/releases/download/v${version}/Optimusic-Linux.deb";
    hash = "sha256-J4QWd+OTbBdrnmYKR8eK/VrnqJI8+vmaqHzHxI5vWiQ=";
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    wrapGAppsHook3
  ];

  buildInputs = [
    gtk3
    webkitgtk_4_1
    libsoup_3
    libayatana-appindicator
    glib-networking
    gdk-pixbuf
    glib
    dbus
    cairo
    pango
    harfbuzz
    stdenv.cc.cc.lib
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
  ];

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb --extract "$src" .
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    cp -r usr/* "$out/"
    runHook postInstall
  '';

  preFixup = ''
    gappsWrapperArgs+=(
      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$out/lib/Optimusic/gstreamer-1.0:${gstPluginPath}"
      --set WEBKIT_GST_ALLOWED_URI_PROTOCOLS asset
    )
  '';

  meta = with lib; {
    description = "Unofficial lightweight YouTube Music desktop client built with Tauri";
    homepage = "https://github.com/ImCYMBIOT/optimusic";
    license = licenses.mit;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "optimusic";
    maintainers = with maintainers; [ ];
  };
}
