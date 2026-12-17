{ lib, pkgs, ... }:
{
  options.programs.marq = {
    enable = lib.mkEnableOption "MARQ, a native, familiar music streaming client";

    package = lib.mkOption {
      type = lib.types.package;
    };

    settings = lib.mkOption {
      type = (pkgs.formats.toml { }).type;
      default = { };
      example = {
        playback.gapless = true;
        appearance = {
          theme = "dark";
          icons = "solar";
        };
      };
      description = ''
        Configuration written to {file}`$XDG_CONFIG_HOME/marq/settings.toml`.
        Same tables and keys as the app's file. Set keys are merged on switch and
        each launch, and omitted keys are kept. A {file}`settings.json` an older
        MARQ left is moved over by the app first, and the settings apply from
        the launch after that.
      '';
    };
  };
}
