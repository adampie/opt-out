{
  name = "rex";
  meta = {
    description = "Terminal and terminal multiplexer built on libghostty, with sessions that run on a Rex server";
    homepage = "https://www.superlogical.com/rex";
    documentation = "https://www.superlogical.com/rex/docs/security/privacy";
    lastChecked = "2026-12-14";
    # The macOS app's update check sends IP and app, Sparkle and macOS versions
    # and cannot be disabled. Still false: an update check is not telemetry.
    hasTelemetry = false;
  };
  variables = { };
  commands = { };
  config = { };
}
