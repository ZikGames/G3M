{ inputs, ... }:
{
  flake-file.inputs.deltarune-nix.url = "github:MichailiK/deltarune-nix";

  perSystem =
    { pkgs, ... }:
    let
      runner = inputs.deltarune-nix.packages.${pkgs.stdenv.hostPlatform.system}.default;

      # G3M copies this file next to a chapter before a direct launch, so it
      # starts the chapter it was copied into and the menu from the game root.
      launcher = pkgs.writeShellApplication {
        name = "DELTARUNE";
        text = ''
          here=$(cd "$(dirname "$0")" && pwd)
          name=$(basename "$here")

          case "$name" in
            chapter*_windows)
              exec "$here/../deltarune" -gamedir "/$name" -game data.win launcher switch_-1 returning_0
              ;;
            *)
              exec "$here/deltarune"
              ;;
          esac
        '';
      };
    in
    {
      packages.deltarune = runner;

      packages.deltarune-seed = pkgs.writeShellApplication {
        name = "g3m-deltarune-seed";
        runtimeInputs = [ pkgs.coreutils ];
        text = ''
          runner=${runner}
          target=''${1:-$HOME/.local/share/DELTARUNE}
          stamp="$target/.g3m-runner"

          if [ -d "$target" ] && [ -n "$(ls -A "$target")" ] && [ ! -e "$stamp" ]; then
            echo "g3m-deltarune-seed: $target exists and was not created by this script" >&2
            exit 1
          fi

          if [ -e "$stamp" ] && [ "$(cat "$stamp")" = "$runner" ]; then
            exit 0
          fi

          rm -rf "$target"
          mkdir -p "$target"
          cp -a "$runner"/bin/. "$target"/
          chmod -R u+w "$target"
          echo "$runner" > "$stamp"

          install -m755 ${launcher}/bin/DELTARUNE "$target/DELTARUNE"
          for chapter in "$target"/chapter*_windows; do
            [ -d "$chapter" ] || continue
            install -m755 ${launcher}/bin/DELTARUNE "$chapter/DELTARUNE"
          done
        '';
      };
    };
}
