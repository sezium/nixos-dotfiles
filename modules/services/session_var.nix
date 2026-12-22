# -----------------------------------------------------------------------------
# Session Variables
# -----------------------------------------------------------------------------
#
# Reference: https://nixos.wiki/wiki/Environment_variables
# Last updated: 2025-10-09
#
# -----------------------------------------------------------------------------
{ apps, ... }:
{
  environment.sessionVariables = apps.env // {
    CHROME_EXECUTABLE = apps.env.BROWSER;
  };
}
