{
  config,
  lib,
  inputs,
  ...
}:
let
  cfg = config.modulos.home.apps.heronite;
in
{
  imports = [ inputs.heronite-nix.homeManagerModules.default ];

  options.modulos.home.apps.heronite = {
    enable = lib.mkEnableOption "Heronite (launcher de juegos para Linux)";
  };

  config = lib.mkIf cfg.enable {
    programs.heronite.enable = true;
  };
}
