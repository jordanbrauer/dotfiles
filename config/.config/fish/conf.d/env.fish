# Environment variables
set -gx GOPATH $HOME/go
set -gx SHELL (which fish)
set -gx EDITOR hx
set -gx VISUAL hx
set -gx MANPAGER "less -R --use-color -Dd+231 -Du+253 -DS+49.240"
set -gx CLICOLOR 1
set -gx VIMRC ~/.vimrc
set -gx GPG_TTY (tty)
set -gx GREP_OPTIONS --color=auto
set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
set -gx JQ_COLORS "0;36:0;36:0;36:0;34:0;37:0;37:0;37:2;37"
set -gx BEADS_DIR $HOME/.beads

# LS_COLORS via vivid (darkvoid theme)
set -gx LS_COLORS (vivid generate darkvoid)

# FZF theme (darkvoid palette)
set -gx FZF_DEFAULT_OPTS '--color=fg:#c0c0c0,fg+:#e6e6e6,bg:#1c1c1c,bg+:#303030
  --color=hl:#1bfd9c,hl+:#bdfe58,info:#a1a1a1,marker:#bdfe58
  --color=prompt:#bdfe58,spinner:#66b2b2,pointer:#1bfd9c,header:#f1f1f1
  --color=gutter:#1c1c1c,border:#585858,label:#7fa1c3,query:#c0c0c0
  --border="rounded" --border-label="" --preview-window="border-rounded" --padding="1"
  --prompt="λ " --marker="+" --pointer=">" --separator="─"
  --scrollbar="|" --layout="reverse" --info="right"'

# lazygit on macOS reads ~/Library/Application Support/lazygit; point it at the XDG config
set -gx LG_CONFIG_FILE ~/.config/lazygit/config.yml
