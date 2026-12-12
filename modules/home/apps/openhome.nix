{
  config,
  lib,
  inputs,
  ...
}:
let
  cfg = config.modulos.home.apps.openhome;
in
{
  imports = [ inputs.openhome.homeManagerModules.default ];

  options.modulos.home.apps.openhome = {
    enable = lib.mkEnableOption "OpenHome (gestor de Pokémon entre partidas)";
  };

  config = lib.mkIf cfg.enable {
    programs.openhome.enable = true;
  };
}
