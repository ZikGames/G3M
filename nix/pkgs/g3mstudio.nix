{
  perSystem =
    { pkgs, lib, ... }:
    {
      packages.g3mstudio = pkgs.buildDotnetModule {
        pname = "g3mstudio";
        version = "1.2.1";

        src = pkgs.fetchFromGitHub {
          owner = "y114git";
          repo = "G3MStudio";
          tag = "1.2.1";
          hash = "sha256-NG4Y+WApDxv+iGZXZNxQBjC1sdUYJ3gXX93tSJjIOZE=";
        };

        dotnet-sdk = pkgs.dotnetCorePackages.sdk_10_0;
        dotnet-runtime = pkgs.dotnetCorePackages.runtime_10_0;

        projectFile = "G3MStudio/G3MStudio.csproj";
        nugetDeps = ./g3mstudio-deps.json;

        selfContainedBuild = true;
        dotnetFlags = [ "-p:PublishSingleFile=false" ];

        nativeBuildInputs = [
          pkgs.copyDesktopItems
          pkgs.imagemagick
        ];

        postInstall = ''
          for size in 128 256; do
            iconDir="$out/share/icons/hicolor/''${size}x''${size}/apps"
            mkdir -p "$iconDir"
            magick "$src/G3MStudio/Assets/G3MStudio.ico" -resize "''${size}x''${size}" \
              "$iconDir/g3mstudio.png"
          done
        '';

        desktopItems = [
          (pkgs.makeDesktopItem {
            name = "g3mstudio";
            exec = "G3MStudio";
            icon = "g3mstudio";
            desktopName = "G3MStudio";
            genericName = "GameMaker data editor";
            comment = "Editor for GameMaker data files: sprites, sounds, objects, rooms and code";
            categories = [
              "Game"
              "Utility"
              "Development"
            ];
          })
        ];

        executables = [ "G3MStudio" ];
        runtimeDeps = [
          pkgs.stdenv.cc.cc.lib
          pkgs.icu
          pkgs.openssl
          pkgs.fontconfig
          pkgs.freetype
          pkgs.libGL
          pkgs.libxkbcommon
          pkgs.libX11
          pkgs.libICE
          pkgs.libSM
          pkgs.libXcursor
          pkgs.libXi
          pkgs.libXrandr
        ];

        meta = {
          description = "Editor for GameMaker data files: sprites, sounds, objects, rooms and code";
          homepage = "https://github.com/y114git/G3MStudio";
          license = lib.licenses.gpl3Only;
          mainProgram = "G3MStudio";
        };
      };
    };
}
