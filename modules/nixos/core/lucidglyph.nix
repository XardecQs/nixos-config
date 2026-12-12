{
  config,
  lib,
  inputs,
  ...
}:
let
  cfg = config.modulos.nixos.core.lucidglyph;
in
{
  imports = [ inputs.lucidglyph.nixosModules.default ];

  options.modulos.nixos.core.lucidglyph = {
    enable = lib.mkEnableOption "lucidglyph (mejoras de renderizado de fuentes)";

    blacklist = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = ''
        Nombres de archivo de los módulos de lucidglyph que se excluyen,
        tanto de fontconfig como de variables de entorno.
      '';
      example = [ "70-lucidglyph-icon-fonts-manual.conf" ];
    };
  };

  config = lib.mkIf cfg.enable {
    programs.lucidglyph = {
      enable = true;
      inherit (cfg) blacklist;
    };
  };
}
