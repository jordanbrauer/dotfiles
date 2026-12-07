#!/usr/bin/env janet
#
# dotfiles CLI — janet orchestration for install/sync/secrets.
# Invoked from the repo root (the Makefile wraps these subcommands).

(import ./lib/sync)
(import ./lib/install)
(import ./lib/secrets)

(def usage
  ``
  Usage: janet bin/dotfiles.janet <command>

  Commands:
    install      Install dependencies (brew formulae/casks, npm globals)
    sync         Symlink all config packages into $HOME via stow
    sync-check   Preview symlink changes without modifying files
    secrets      Prompt for and write untracked secret files (task-16)
    help         Show this message

  Run via make targets (make install/sync/sync-check) or directly.
  ``)

(defn main
  [& args]
  (def cmd (get args 1 "help"))
  (cond
    (= cmd "install") (install/run)
    (= cmd "sync") (sync/run [])
    (= cmd "sync-check") (sync/run ["--simulate" "--verbose"])
    (= cmd "secrets") (secrets/run ;(drop 2 args))
    (has-value? ["help" "--help" "-h"] cmd) (print usage)
    (do
      (eprintf "dotfiles: unknown command: %s\n" cmd)
      (print usage)
      (os/exit 1))))
