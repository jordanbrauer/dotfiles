# Bare-minimum interactive zsh fallback. See backlog decision-3.
# If you find yourself adding more here, revisit the decision first.

export EDITOR=hx

# History
HISTFILE=~/.zsh_history
HISTSIZE=1000
SAVEHIST=1000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# Standard completion system
autoload -Uz compinit && compinit
