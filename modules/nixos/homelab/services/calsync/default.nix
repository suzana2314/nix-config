{
  inputs,
  lib,
  config,
  ...
}:
let
  inherit (config) homelab;
  service = "calsync";
  cfg = homelab.services.${service};
in
{
  imports = [ inputs.calsync.nixosModules.default ];

  options.homelab.services.${service} = {
    enable = lib.mkEnableOption {
      description = "Enable ${service}";
    };
    passwordFile = lib.mkOption {
      type = lib.types.path;
    };
  };

  config = lib.mkIf cfg.enable {
    services.${service} = {
      enable = true;
      inherit (cfg) passwordFile;
      schedule = "hourly";
      settings = {
        caldav = {
          url = "https://dav.${homelab.baseDomain}";
          username = "suz-radicale";
          create_missing = true;
        };
        sources = {
          holidays = {
            enabled = true;
            calendar = "Holidays";
            years_back = 0;
            years_ahead = 2;
            countries = [ "pt" ];
          };
          ics = [
            {
              name = "Benfica";
              url = "https://ics.ecal.com/ecal-sub/6a8ad98a74348000028d058f/SL%20Benfica.ics";
              calendar = "Benfica";
            }
          ];
        };
      };
    };
  };
}
