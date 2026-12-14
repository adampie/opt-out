{
  # Covers crash reports only; usage telemetry still needs the DisableTelemetry enterprise policy.
  name = "firefox";
  meta = {
    description = "Mozilla Firefox web browser";
    homepage = "https://github.com/mozilla-firefox/firefox";
    documentation = "https://source.firefox.dev/docs/toolkit/crashreporter/crashreporter/index.html";
    lastChecked = "2026-12-14";
    hasTelemetry = true;
  };
  variables = {
    MOZ_CRASHREPORTER_DISABLE = "1";
  };
  commands = { };
  config = { };
}
