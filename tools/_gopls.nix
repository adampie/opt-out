{
  name = "gopls";
  meta = {
    description = "Go language server";
    homepage = "https://github.com/golang/tools/tree/master/gopls";
    documentation = "https://go.dev/doc/telemetry";
    lastChecked = "2026-12-14";
    hasTelemetry = true;
  };
  variables = { };
  commands = {
    disable = "go telemetry off";
    status = "go telemetry";
  };
  config = { };
}
