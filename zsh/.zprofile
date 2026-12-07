# Bare-minimum zsh fallback for contexts that cannot use fish.
# Deliberately spartan — see backlog decision-3.
# No prompt framework, no aliases, no plugins.

# Homebrew environment (PATH, MANPATH, INFOPATH, HOMEBREW_*)
if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# juliaup-managed Julia toolchain (replaces its self-managed ~/.zshrc block)
if [ -d "$HOME/.juliaup/bin" ]; then
    PATH="$HOME/.juliaup/bin:$PATH"
    export PATH
fi

# Secrets for non-fish contexts (untracked KEY=value file; see secrets/)
if [ -f "$HOME/.config/secrets.env" ]; then
    set -a
    . "$HOME/.config/secrets.env"
    set +a
fi
