# ~/.config/fish/conf.d/aliases.fish
# =============================================================================
# WHEN:    Interactive Fish sessions
# PURPOSE: Aliases and abbreviations. Keep these in sync with .bashrc and
#          .zshrc so behavior is consistent regardless of which shell you're in.
#
#          abbr expands inline before execution — you and AI agents reading
#          terminal history always see the real command, not the shorthand.
#          Use alias only for wrappers you never want expanded.
#
# PUT HERE:    abbr for typed shorthands, alias for wrappers
# DON'T PUT:  PATH (→ 10-env.fish), Node setup (→ 20-node.fish)
# =============================================================================

status is-interactive || return

# --- Abbreviations (expand inline) ---
abbr --add pn  pnpm
abbr --add gi  git
abbr --add gst "git status"
abbr --add gco "git checkout"
abbr --add gcm "git commit -m"
abbr --add gpl "git pull"
abbr --add gps "git push"

# --- Aliases ---
alias l     "ls -la"
alias ll    "ls -lah"
alias q     "exit"
alias nf    "neofetch"
alias oc    "opencode"
alias ag    "Antigravity"
alias dev   "pnpm dev"
alias build "pnpm build"
alias lint  "pnpm lint"
alias c     "clear"

# --- OMP Profiles ---
alias omph      "omp --config ~/.omp/agent/profiles/heavy.yml"
alias ompl      "omp --config ~/.omp/agent/profiles/lean.yml"
alias omag      "omp --config ~/.omp/agent/profiles/agy.yml"
alias omds      "omp --config ~/.omp/agent/profiles/deepseek.yml"
alias omd       "omp --config ~/.omp/agent/profiles/default.yml"
alias omc       "omp --config ~/.omp/agent/profiles/copilot.yml"
alias omg       "omp --config ~/.omp/agent/profiles/gemini.yml"


# --- PATH Alias ---
alias wd "cd ~/Workspace"
alias upw "cd ~/Workspace/upwork"