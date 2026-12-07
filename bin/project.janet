(declare-project
  :name "dotfiles"
  :description "Janet tooling for jorb's dotfiles: install, sync, and secrets orchestration"
  :dependencies [
    # Shell-out ergonomics for orchestrating stow/brew/etc.
    "https://github.com/andrewchambers/janet-sh.git"
    # General utilities (paths, cli, file helpers)
    "https://github.com/janet-lang/spork.git"
  ])
