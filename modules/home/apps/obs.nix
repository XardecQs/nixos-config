{
  pkgs,
  lib,
  config,
  ...
}:
let
  cfg = config.modulos.home.apps.obs;
in
{
  options.modulos.home.apps.obs = {
    enable = lib.mkEnableOption "OBS Studio";

    # OBS sale de unstable. Se omite el plugin de hotkeys Wayland
    # (obs-wayland-hotkeys) porque Sway no implementa GlobalShortcuts.
    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.unstable.obs-studio;
      description = "Paquete de OBS Studio a usar.";
    };

    plugins = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [ ];
      description = "Plugins de OBS Studio a instalar.";
      example = lib.literalExpression "[ pkgs.unstable.obs-studio-plugins.obs-backgroundremoval ]";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.obs-studio = {
      enable = true;
      inherit (cfg) package plugins;
    };
  };
}
