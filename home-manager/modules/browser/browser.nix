{
  programs.librewolf = {
    enable = true;
    settings = {
      "signon.rememberSignons" = true;
      "privacy.clearOnShutdown.cookies" = false;
      "privacy.clearOnShutdown.history" = false;
      "privacy.sanitize.sanitizeOnShutdown" = false;
    };
  };

}
