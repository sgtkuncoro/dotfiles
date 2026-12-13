# ~/.config/fish/config.fish
# =============================================================================
# WHEN:    Every Fish session (conf.d/ files load BEFORE this)
# PURPOSE: Intentionally minimal. All config lives in conf.d/ files.
#
# Load order:
#   conf.d/env.fish      → PATH and environment variables
#   conf.d/aliases.fish  → aliases and abbreviations
#   conf.d/node.fish     → Node / fnm setup
#   conf.d/theme.fish    → prompt and theme
#   conf.d/local.fish    → machine-local overrides (gitignore this)
#   config.fish          ← you are here (runs last)
# =============================================================================


# Added by Antigravity CLI installer
set -gx PATH "/Users/skymac/.local/bin" $PATH

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :
