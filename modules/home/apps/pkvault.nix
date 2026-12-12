{
  config,
  lib,
  inputs,
  ...
}:
let
  cfg = config.modulos.home.apps.pkvault;
in
{
  imports = [ inputs.pkvault.homeManagerModules.default ];

  options.modulos.home.apps.pkvault = {
    enable = lib.mkEnableOption "PKVault (gestor de guardados Pokémon)";
  };

  config = lib.mkIf cfg.enable {
    programs.pkvault.enable = true;
  };
}
