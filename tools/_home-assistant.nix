{
  name = "home-assistant";
  meta = {
    description = "Open-source home automation platform";
    homepage = "https://github.com/home-assistant/core";
    documentation = "https://www.home-assistant.io/integrations/analytics/";
    lastChecked = "2026-12-14";
    hasTelemetry = true;
  };
  variables = { };
  commands = { };
  config = {
    "Settings > System > Analytics" = {
      "Basic analytics" = "off";
      "Usage analytics" = "off";
      "Statistics" = "off";
      "Diagnostics" = "off";
    };
  };
}
