{
  name = "noctalia";
  meta = {
    description = "Wayland desktop shell";
    homepage = "https://github.com/noctalia-dev/noctalia";
    documentation = "https://noctalia.dev/privacy";
    lastChecked = "2026-12-14";
    hasTelemetry = true;
  };
  variables = { };
  commands = { };
  config = {
    "~/.config/noctalia/config.toml" = {
      "shell.telemetry_enabled" = "false";
    };
  };
}
