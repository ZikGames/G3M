{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      game = (import ./lib/_yoyo.nix { inherit inputs pkgs; }).mkGame {
        name = "pizzatower";
        version = "2022.11.1.75";
        executable = "PizzaTower";

        # the unofficial Linux port keeps FMOD and the SSL 1.0 libraries here
        libDirs = [
          "lib_x64"
          "lib_arm64"
        ];

        # the runner reads `game.unx` from the game folder and hands the game
        # `assets/` as its working directory; G3M patches `data.win` in the
        # folder. both layouts end up as: data file in the root, `assets/game.unx`
        # a link to it, included files in `assets/`.
        prepare = ''
          $DRY_RUN_CMD mkdir -p assets
          if [ -f assets/game.unx ] && [ ! -L assets/game.unx ]; then
            $DRY_RUN_CMD mv assets/game.unx data.win
          fi
          if [ ! -e assets/game.unx ]; then
            $DRY_RUN_CMD ln -s ../data.win assets/game.unx
          fi
          for entry in lang options.ini credits.txt noisecredits.txt; do
            if [ -e "$entry" ] && [ ! -e "assets/$entry" ]; then
              $DRY_RUN_CMD mv "$entry" "assets/$entry"
            fi
          done
        '';
      };
    in
    {
      packages.pizzatower-runner = game.runner;
      packages.pizzatower-seed = game.seed;
    };
}
