# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:$HOME/.docker/bin"
# End of Docker Desktop section.

if status is-interactive
    set -g fish_greeting

    # Vi keybindings
    fish_vi_key_bindings

    # Keybindings
    bind \ce edit_command_buffer        # ctrl-e: edit command in $EDITOR
    bind -M insert \ce edit_command_buffer

    # Cursor shape per vi mode
    set -g fish_cursor_default block
    set -g fish_cursor_insert block
    set -g fish_cursor_replace_one block
    set -g fish_cursor_visual block

    # Dark Void syntax colors
    # Palette: bg=#1c1c1c fg=#c0c0c0 dim=#585858 muted=#404040
    #          accent=#1bfd9c cursor=#bdfe58 string=#d1d1d1 red=#ffb3ba cyan=#66b2b2
    set -g fish_color_normal         c0c0c0    # typed text
    set -g fish_color_command        c0c0c0    # recognized commands
    set -g fish_color_keyword        c0c0c0 --bold  # keywords (if, for, etc.)
    set -g fish_color_param          d1d1d1    # arguments / sub-commands
    set -g fish_color_option         d1d1d1    # --flags
    set -g fish_color_quote          d1d1d1    # 'strings'
    set -g fish_color_escape         66b2b2    # \n, \t, etc.
    set -g fish_color_operator       1bfd9c    # pipes, &&, etc.
    set -g fish_color_end            585858    # ; and statement terminators
    set -g fish_color_redirection    66b2b2    # > >> 2>&1
    set -g fish_color_comment        585858    # # comments
    set -g fish_color_error          ffb3ba    # invalid input
    set -g fish_color_autosuggestion 404040    # history suggestions
    set -g fish_color_valid_path     --underline  # underline valid paths
    set -g fish_color_selection      bdfe58 --background=303030  # selection highlight
    set -g fish_color_search_match   bdfe58 --background=303030  # search matches
    set -g fish_color_cancel         ffb3ba    # ctrl-c indicator
    set -g fish_color_cwd            1bfd9c    # current directory in default prompt
    set -g fish_color_user           c0c0c0    # username
    set -g fish_color_host           c0c0c0    # hostname
    set -g fish_color_host_remote    a1a1a1    # remote hostname (SSH)
    set -g fish_color_status         ffb3ba    # exit code

    # Pager (tab-completion menu)
    set -g fish_pager_color_completion        c0c0c0              # completion text
    set -g fish_pager_color_description       585858 --italics    # description text
    set -g fish_pager_color_prefix            1bfd9c --bold       # matched prefix
    set -g fish_pager_color_progress          a1a1a1 --background=404040  # progress bar
    set -g fish_pager_color_selected_background --background=303030
    set -g fish_pager_color_selected_completion   e6e6e6
    set -g fish_pager_color_selected_description  e6e6e6 --italics
    set -g fish_pager_color_selected_prefix       e6e6e6 --bold

    # Abbreviations — expand in-place so the full command appears in history.
    # This is the idiomatic fish alternative to aliases. When you type "cat"
    # and press space, it visibly becomes "bat" — transparent and searchable.
    abbr --add cp 'cp -iv'
    abbr --add mv 'mv -iv'
    abbr --add less 'less -FSRXc'
    abbr --add nvm fnm
    abbr --add todo todo.sh
    abbr --add cat bat
    abbr --add vim nvim
    abbr --add top btm
    abbr --add edit hx
    abbr --add rot13 "tr 'A-Za-z' 'N-ZA-Mn-za-m'"
    abbr --add co code_open

    # ZK note shortcuts
    abbr --add zke  'zk edit -i'
    abbr --add zkr  'zk recent'
    abbr --add zkl  'zk last'
    abbr --add zki  'zk index'
    abbr --add zkg  'zk graph -f json -q'

    # Source API keys (separate file, not tracked in version control)
    set -l secrets_file ~/.config/fish/secrets.fish
    if test -f $secrets_file
        source $secrets_file
    end
end

# kimi-code
fish_add_path -g "$HOME/.kimi-code/bin"

# FNM must initialize after all fish_add_path calls to take precedence over Homebrew Node.
# When enabling this, remove or comment out conf.d/fnm.fish to avoid initializing FNM twice.
# fnm env --shell fish | source

# pnpm
set -gx PNPM_HOME "$HOME/Library/pnpm"
if test "$PATH[1]" != "$PNPM_HOME/bin"
  set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end

# Pi subagents (@everyx/pi-subagent): allow delegation two levels deep (default cap 1)
set -gx PI_SUBAGENT_MAX_DEPTH 2
