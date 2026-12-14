{
  name = "atuin";
  meta = {
    description = "Shell history sync and search";
    homepage = "https://github.com/atuinsh/atuin";
    documentation = "https://github.com/atuinsh/atuin/blob/main/docs/docs/ai/mcp.md";
    lastChecked = "2026-12-14";
    hasTelemetry = true;
  };
  variables = { };
  commands = { };
  config = {
    "~/.atuin/config.toml" = {
      "mcp.feedback" = "false";
    };
  };
}
