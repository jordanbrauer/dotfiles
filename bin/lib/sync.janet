# Symlink orchestration: wraps GNU stow (see backlog decision-1).
#
# Stow packages live at the repo root and mirror $HOME structure.
# --no-folding keeps mixed directories real so future state/private
# files (e.g. fish_variables, secrets.fish) never land in the repo.

(import sh)

(def packages
  ["config" "todo" "git" "nb" "misc" "zsh" "local"])

# This file lives at <repo>/bin/lib/sync.janet; resolved at load time
# because the current-file dynamic binding is unbound after loading.
(def repo-root
  (string (first (string/split "/bin/lib/" (os/realpath (dyn :current-file))))))

(defn run
  [extra-flags]
  (def home (os/getenv "HOME"))
  (printf "stowing packages: %s" (string/join packages " "))
  (unless (empty? extra-flags)
    (printf "extra stow flags: %s" (string/join extra-flags " ")))
  # NB: janet-sh's macro DSL quotes bare symbols as literals —
  # variables must be interpolated with ,expr (unquote).
  (def [code]
    (sh/run "stow" "--no-folding" ;extra-flags
            "--dir" ,repo-root
            "--target" ,home
            ;packages))
  (if (zero? code)
    (print "sync: ok")
    (do
      (eprintf "sync: stow exited with code %d" code)
      (os/exit code))))
