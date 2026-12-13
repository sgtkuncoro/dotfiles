# ~/.config/fish/conf.d/env.fish
# =============================================================================
# WHEN:    Interactive Fish sessions (loads first — 00 prefix)
# PURPOSE: Fish-native PATH and env. fish_add_path is idempotent — safe to
#          call every start, deduplicates automatically. Ensures PATH is
#          correct even when Fish is opened directly by an agent or IDE.
#
# PUT HERE:    fish_add_path calls, set -gx for env vars
# DON'T PUT:  Aliases (→ 10), Node (→ 20)
# =============================================================================

status is-interactive || return

set -gx EDITOR nvim
set -gx PAGER less
set -gx LANG en_US.UTF-8
set -gx LC_ALL en_US.UTF-8
set -gx CLICOLOR 1

fish_add_path /opt/homebrew/bin
fish_add_path /opt/homebrew/sbin

set -gx BUN_INSTALL $HOME/.bun
fish_add_path $BUN_INSTALL/bin

set -gx PNPM_HOME $HOME/Library/pnpm
fish_add_path $PNPM_HOME

fish_add_path $HOME/.antigravity/antigravity/bin
fish_add_path $HOME/.lmstudio/bin
fish_add_path $HOME/.opencode/bin
fish_add_path $HOME/.cargo/bin


alias cl "clear"
