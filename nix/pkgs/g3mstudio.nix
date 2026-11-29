{
  perSystem =
    { pkgs, lib, ... }:
    {
      packages.g3mstudio = pkgs.buildDotnetModule {
        pname = "g3mstudio";
        version = "1.0.0";

        src = pkgs.fetchFromGitHub {
          owner = "y114git";
          repo = "G3MStudio";
          tag = "1.0.0";
          hash = "sha256-9udbUXWq4HQ0wgw0SuaH7MGKnjGfHfjzGDRWVl+p63Y=";
        };

        dotnet-sdk = pkgs.dotnetCorePackages.sdk_10_0;
        dotnet-runtime = pkgs.dotnetCorePackages.runtime_10_0;

        projectFile = "G3MStudio/G3MStudio.csproj";
        nugetDeps = ./g3mstudio-deps.json;

        selfContainedBuild = true;
        dotnetFlags = [ "-p:PublishSingleFile=false" ];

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
