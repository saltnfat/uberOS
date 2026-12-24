{
  uberOS,
  host,
  inputs,
  lib,
  ...
}:
let
  inherit (uberOS) steamOSExperience;
in
{
  jovian = lib.mkIf (steamOSExperience == true) {
    steam.enable = true;
    steam.autoStart = true;
  };
}
