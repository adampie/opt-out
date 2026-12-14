{
  name = "sponsorblock";
  meta = {
    description = "Browser extension that skips sponsored segments in YouTube videos";
    homepage = "https://github.com/ajayyy/SponsorBlock";
    documentation = "https://gist.github.com/ajayyy/aa9f8ded2b573d4f73a3ffa0ef74f796";
    lastChecked = "2026-12-14";
    hasTelemetry = true;
  };
  variables = { };
  commands = { };
  config = {
    "Extension options" = {
      "Enable skip count tracking" = "off";
      "Enable skip count tracking in private/incognito tabs" = "off";
    };
  };
}
