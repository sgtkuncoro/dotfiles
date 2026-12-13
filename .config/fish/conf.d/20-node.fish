# ~/.config/fish/conf.d/20-node.fish
# =============================================================================
# WHEN:    Interactive Fish sessions
# PURPOSE: Node version management via fnm (Fish-native, replaces nvm).
#          nvm is a bash/zsh shell function — invisible in Fish.
#          fnm is a real binary, fast, and supports .nvmrc auto-switching.
#          bash/zsh use nvm directly (loaded in .profile, activated in rc files).
#
# Setup (one time):
#   brew install fnm
#   fnm install 22
#   fnm default 22
#
# PUT HERE:    fnm env call only
# DON'T PUT:  nvm use (bash function), hardcoded node paths
# =============================================================================

status is-interactive || return

if command -q fnm
  fnm env --use-on-cd --shell fish | source
end
# Not installed yet? node is still on PATH from parent shell.
# brew install fnm when ready.
