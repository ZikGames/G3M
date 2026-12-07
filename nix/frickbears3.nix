{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      game = (import ./lib/_yoyo.nix { inherit inputs pkgs; }).mkGame {
        name = "frickbears3";
        version = "2023.8.2.152";
        executable = "Frickbears3";
        # `2303` is an older copy of the game from before the update. (yea, i am keeping older versions in game folder itself)
        exclude = [ "2303" ];
      };
    in
    {
      packages.frickbears3-runner = game.runner;
      packages.frickbears3-seed = game.seed;
    };
}
