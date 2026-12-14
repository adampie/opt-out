{
  # The browser SSH client uploads Tailscale logs unless headscale tells it to stop.
  name = "headplane";
  meta = {
    description = "Web UI for headscale";
    homepage = "https://github.com/tale/headplane";
    documentation = "https://github.com/juanfont/headscale/blob/main/hscontrol/types/config.go";
    lastChecked = "2026-12-14";
    hasTelemetry = true;
  };
  variables = { };
  commands = { };
  config = {
    "/etc/headscale/config.yaml" = {
      "logtail.enabled" = "false";
    };
  };
}
