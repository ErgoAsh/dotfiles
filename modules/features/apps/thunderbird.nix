{ ... }:
{
  flake.modules.homeManager.thunderbird =
    { ... }:
    {
      programs.thunderbird = {
        enable = true;
        profiles.default = {
          isDefault = true;
          settings = {
            "calendar.timezone.local" = "Europe/Warsaw";
            "calendar.timezone.useSystemTimezone" = false;
            "intl.regional_prefs.use_os_locales" = true;
            "mail.threadpane.listview" = 1;
            "mail.uifontsize" = 14;
          };
        };
      };
    };

  flake.modules.homeManager.thunderbird-online = {
    programs.thunderbird.profiles.default.settings = {
      "mail.server.default.autosync_offline_stores" = false;
      "mail.server.default.offline_download" = false;
    };
  };
}
