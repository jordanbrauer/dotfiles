# Loads and validates dotfiles.toml — the single source of truth for
# packages, dependencies, and untracked secret files.
#
# Everything else reads from `config/config` (decoded TOML, keyword keys)
# so adding a package or dependency never requires touching janet code.

(import tomlin)

(def repo-root
  # This file lives at <repo>/bin/lib/config.janet
  (string (first (string/split "/bin/lib/" (os/realpath (dyn :current-file))))))

(def config-path (string repo-root "/dotfiles.toml"))

(def config (tomlin/toml->janet (slurp config-path)))

(defn validate
  "Return an array of human-readable problems with a decoded config.
  Pure — takes the decoded TOML so tests can pass synthetic configs."
  [cfg]
  (def problems @[])
  (defn- problem [fmt & args] (array/push problems (string/format fmt ;args)))

  (def packages (get cfg :packages))
  (cond
    (nil? packages) (problem "missing top-level `packages` array")
    (not (array? packages)) (problem "`packages` must be an array")
    (empty? packages) (problem "`packages` is empty")
    (each p packages
      (unless (string? p) (problem "package entry %p is not a string" p))))

  (def stow (get cfg :stow))
  (if (nil? stow)
    (problem "missing [stow] table")
    (do
      (when-let [t (get stow :target)] (unless (string? t) (problem "[stow] target must be a string")))
      (when-let [flags (get stow :flags)]
        (if (array? flags)
          (each f flags (unless (string? f) (problem "[stow] flag %p is not a string" f)))
          (problem "[stow] flags must be an array")))))

  (def brew (get cfg :brew))
  (if (nil? brew)
    (problem "missing [brew] table")
    (each key [:formulae :casks]
      (def xs (get brew key))
      (cond
        (nil? xs) (problem "[brew] missing `%s` array" key)
        (not (array? xs)) (problem "[brew] %s must be an array" key)
        (each x xs (unless (string? x) (problem "[brew] %s entry %p is not a string" key x))))))

  (def npm (get cfg :npm))
  (when npm
    (def gs (get npm :globals))
    (if (nil? gs)
      (problem "[npm] missing `globals` array")
      (each x gs (unless (string? x) (problem "[npm] globals entry %p is not a string" x)))))

  (each cmd (get cfg :post_install [])
    (cond
      (not (array? cmd)) (problem "post_install entry %p must be an argv array" cmd)
      (empty? cmd) (problem "post_install entry is an empty argv array")
      (each arg cmd (unless (string? arg) (problem "post_install arg %p is not a string" arg)))))

  (def secrets (get cfg :secrets))
  (if (nil? secrets)
    (problem "missing [secrets] table")
    (do
      (def files (get secrets :files []))
      (if (not (array? files))
        (problem "[secrets] files must be an array of tables")
        (each f files
          (def template (get f :template))
          (def target (get f :target))
          (def format (get f :format))
          (cond
            (nil? template) (problem "secrets.files entry missing template")
            (not (string? template)) (problem "secrets.files template must be a string")
            (nil? target) (problem "secrets.files entry missing target")
            (not (string? target)) (problem "secrets.files target must be a string")
            (not (has-value? ["fish" "env"] format))
            (problem "secrets.files format must be \"fish\" or \"env\", got %p" format))))
      (when-let [git (get secrets :gitconfig_local)]
        (unless (string? git) (problem "[secrets] gitconfig_local must be a string")))))

  problems)

(defn secret-files
  "Decoded [[secrets.files]] entries."
  []
  (get-in config [:secrets :files] []))
