{ inputs, pkgs }:
let
  inherit (pkgs) lib;

  # published by skirlez/gamemaker-flake; pinned so runtime versions and hashes
  # stay reproducible
  runtimeLock = builtins.fromJSON (
    builtins.readFile (pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/skirlez/gamemaker-flake/05ec440dfb5631fc59082bb7f7ee928430e45919/builder/runtimes.lock";
      hash = "sha256-Bva6/0NfWSV3j4EDLygizaQRHjVzwxdbUY0GBq7E/Vw=";
    })
  );

  # a game needs the runtime it was built with, or a newer one
  mkRunnerSource =
    version:
    let
      runtime = runtimeLock.${version} or (throw "unknown GameMaker runtime ${version}");
    in
    pkgs.runCommand "gm-linux-runner-${version}" {
      nativeBuildInputs = [ pkgs._7zz ];
      src = pkgs.fetchurl {
        inherit (runtime.runner) url sha256;
      };
    } ''
      mkdir -p "$out/bin" unpack
      7zz -y x "$src" linux/runner.zip -o"$PWD/unpack" -p'${runtime.runner.password}'
      7zz -y x unpack/linux/runner.zip -o"$out/bin"
      chmod 755 "$out/bin/runner"
    '';
in
{
  inherit runtimeLock mkRunnerSource;

  mkGame =
    {
      name,
      executable,
      version,
      dataFile ? "data.win",
      exclude ? [ ],
      # game folders with libraries the runner has to find, like the port's own
      # FMOD build; they go on LD_LIBRARY_PATH
      libDirs ? [ ],
      # shell run inside the seeded folder to rearrange the layout for the
      # runner and G3M
      prepare ? "",
    }:
    let
      runnerName = "${name}-runner";

      runnerSource = mkRunnerSource version;

      # the runner is built against the nixpkgs of the yoyo-games-runner flake
      runnerPkgs =
        inputs.deltarune-nix.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system};

      runner =
        (inputs.deltarune-nix.inputs.yoyo-games-runner.mkYoYoGamesRunner {
          system = pkgs.stdenv.hostPlatform.system;
          name = runnerName;
          src = "${runnerSource}/bin/runner";
          inherit version;
        }).overrideAttrs
          (final: prev: {
            runtimeDependencies = (prev.runtimeDependencies or [ ]) ++ [
              runnerPkgs.libpulseaudio
              runnerPkgs.libxfixes
            ];

            autoPatchelfIgnoreMissingDeps = [
              "libopenal.so.1"
              "libpulse.so.0"
              "libXfixes.so.3"
            ];
          });

      # the runner reads `game.unx` and G3M patches `data.win`: link them in a
      # flat layout, an `assets/` layout makes its own link in `prepare`
      launcher = pkgs.writeShellApplication {
        name = executable;
        text = ''
          here=$(cd "$(dirname "$0")" && pwd)
          cd "$here"
          if [ ! -d assets ] && [ ! -e game.unx ]; then
            ln -sf ${dataFile} game.unx
          fi
          libs=""
          for dir in ${lib.escapeShellArgs libDirs}; do
            if [ -d "$here/$dir" ]; then
              libs="''${libs:+$libs:}$here/$dir"
            fi
          done
          export LD_LIBRARY_PATH="''${libs:+$libs:}''${LD_LIBRARY_PATH:-}"
          exec "./${runnerName}"
        '';
      };

      seed = pkgs.writeShellApplication {
        name = "g3m-${name}-seed";
        runtimeInputs = [
          pkgs.coreutils
          pkgs.rsync
        ];
        text = ''
          DRY_RUN_CMD="''${DRY_RUN_CMD:-}"
          source=$1
          target=''${2:-$HOME/.local/share/${name}}
          stamp="$target/.g3m-source"
          excludes='${builtins.toJSON exclude}'
          stampValue="${runner} $source $excludes"

          if [ ! -d "$source" ]; then
            echo "g3m-${name}-seed: $source is not a directory" >&2
            exit 1
          fi

          if [ -d "$target" ] && [ -n "$(ls -A "$target")" ] && [ ! -e "$stamp" ]; then
            echo "g3m-${name}-seed: $target exists and was not created by this script" >&2
            exit 1
          fi

          if [ -e "$stamp" ] && [ "$(cat "$stamp")" = "$stampValue" ]; then
            exit 0
          fi

          mkdir -p "$target"
          $DRY_RUN_CMD ${lib.getExe pkgs.rsync} -a --delete \
            ${lib.escapeShellArgs (map (entry: "--exclude=${entry}") exclude)} \
            "$source"/ "$target"/
          $DRY_RUN_CMD chmod -R u+w "$target"
          cd "$target"
          ${prepare}
          $DRY_RUN_CMD echo "$stampValue" > "$stamp"

          $DRY_RUN_CMD install -m755 ${runner}/bin/${runnerName} "$target/${runnerName}"
          $DRY_RUN_CMD install -m755 ${launcher}/bin/${executable} "$target/${executable}"
        '';
      };
    in
    {
      inherit runner seed launcher;
    };
}
