{pkgs ? import <nixpkgs> {}}: let
  heliumIcon = pkgs.fetchurl {
    url = "https://github.com/imputnet/helium/blob/0.14.3/resources/branding/app_icon/raw.png?raw=true";
    sha256 = "sha256-dX8As09QbMdBlDf2KVHa10GecnCumWWPe1VLo6Ofnt0=";
  };
in
  pkgs.appimageTools.wrapType2 {
    pname = "helium";
    version = "0.14.3.1";

    src = pkgs.fetchurl {
      url = "https://github.com/imputnet/helium-linux/releases/download/0.14.3.1/helium-0.14.3.1-x86_64.AppImage";
      sha256 = "sha256-umRDXcHlDRDWpdP4wxr81q+cUXkjiIxyg2AcJRFQaMA=";
    };

    extraInstallCommands = ''
        mkdir -p $out/share/applications
        mkdir -p $out/share/icons/hicolor/256x256/apps

        cat > $out/share/applications/helium.desktop <<EOF
      [Desktop Entry]
      Type=Application
      Name=Helium
      Exec=helium
      Icon=helium
      Categories=Utility;
      EOF

        cp ${heliumIcon} \
           $out/share/icons/hicolor/256x256/apps/helium.png
    '';
  }
