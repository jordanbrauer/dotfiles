# `make doctor` — drift detection for this dotfiles repo itself
# (backlog: CI/CD discussion). Read-only; exits 1 on any problem.

(import sh)
(import ./config :prefix "cfg/")
(import ./secrets :prefix "secrets/")

(def repo-root cfg/repo-root)
(def home (os/getenv "HOME"))
(def problems @[])

(defn- problem
  [fmt & args]
  (array/push problems (string/format fmt ;args)))

(defn- ok
  [fmt & args]
  (printf "  ok   %s" (string/format fmt ;args)))

(defn- walk-files
  "Recursively list files under dir."
  [dir]
  (def out @[])
  (defn- rec [d]
    (each entry (os/dir d)
      (def p (string d "/" entry))
      (case (os/stat p :mode)
        :directory (rec p)
        (array/push out p))))
  (rec dir)
  out)

# --- 1. stow packages exist and README lists them ------------------------
(defn check-packages
  []
  (def readme (slurp (string repo-root "/README.md")))
  (each pkg (get cfg/config :packages)
    (if (os/stat (string repo-root "/" pkg) :mode)
      (ok "package %s exists" pkg)
      (problem "package %s missing at repo root" pkg))
    (if (string/find (string "`" pkg "`") readme)
      (ok "README lists package %s" pkg)
      (problem "README does not list package %s" pkg))))

# --- 2. secrets templates declare matching keys --------------------------
(defn check-templates
  []
  # Every secrets template must declare the same key set — a key missing
  # from one format means that runtime context won't see it.
  (def parsed
    (seq [f :in (cfg/secret-files)]
      {:format (get f :format)
       :keys (secrets/keys-from-template
               (slurp (string repo-root "/secrets/" (get f :template)))
               (keyword (get f :format)))}))
  (when (pos? (length parsed))
    (def reference (get (first parsed) :keys))
    (def ref-name (get (first parsed) :format))
    (each t parsed
      (each k reference
        (if (has-value? (get t :keys) k)
          (ok "template key %s present in %s" k (get t :format))
          (problem "key %s missing from %s template (present in %s)"
                   k (get t :format) ref-name)))
      (each k (get t :keys)
        (unless (has-value? reference k)
          (problem "key %s in %s template missing from %s template"
                   k (get t :format) ref-name))))))

(defn check-gitignore
  []
  (def ignores (slurp (string repo-root "/.gitignore")))
  (def secret-paths
    (filter |(os/stat (string repo-root "/" $))
            (array/concat
              (seq [f :in (cfg/secret-files)] (get f :target))
              (if-let [gc (get-in cfg/config [:secrets :gitconfig_local])] [gc] []))))
  (each path secret-paths
    (if (string/find path ignores)
      (ok "gitignore covers %s" path)
      (problem "secret path %s is NOT gitignored" path)))
  # Templates must never be ignored.
  (each path ["secrets/secrets.fish.template" "secrets/secrets.env.template"]
    (when (string/find path ignores)
      (problem "template %s must not be gitignored" path))))

# --- 4. stow links are present and point at the repo --------------------
(defn check-links
  []
  (each pkg (get cfg/config :packages)
    (def pkg-dir (string repo-root "/" pkg))
    (when (os/stat pkg-dir :mode)
      (each path (walk-files pkg-dir)
        (def rel (string (slice path (+ 1 (length pkg-dir)))))
        (def target (string home "/" rel))
        (def real (protect (os/realpath target)))
        (def want (os/realpath path))
        (cond
          (not (real 0)) (problem "not linked: %s (run make sync)" target)
          (not= (real 1) want) (problem "wrong link target: %s -> %s" target (real 1)))))))

# --- 5. executable bits on scripts --------------------------------------
(defn check-exec-bits
  []
  (each path (walk-files (string repo-root "/local"))
    (if (sh/$? "test" "-x" ,path)
      (ok "executable %s" (string (slice path (+ 1 (length repo-root)))))
      (problem "not executable: %s" path)))
  (each path (walk-files (string repo-root "/config/.config/television/scripts"))
    (when (and (not (string/has-suffix? ".janet" path))
               (with [f (file/open path :r)]
                 (def line (file/read f :line))
                 (and line (string/has-prefix? "#!" line))))
      (unless (sh/$? "test" "-x" ,path)
        (problem "not executable: %s" path)))))

# --- 6. janet version ----------------------------------------------------
(defn check-janet-version
  []
  (def v janet/version)
  (def [major minor] (peg/match ~(sequence (capture (some :d)) "." (capture (some :d))) v))
  (if (and major
           (or (> (scan-number major) 1)
               (and (= (scan-number major) 1) (>= (scan-number minor) 30))))
    (ok "janet version %s (>= 1.30)" v)
    (problem "janet version %s is older than 1.30" v)))

# --- 7. brew formulae still exist (--formulae, slow: hits the network) ---
(defn- tap-of
  "Tap prefix of a fully-qualified formula name, e.g.
  felixkratz/formulae/sketchybar -> felixkratz/formulae."
  [name]
  (def parts (string/split "/" name))
  (if (>= (length parts) 3)
    (string/join (slice parts 0 (dec (length parts))) "/")))

(defn check-formulae
  []
  (def names (array/concat @[]
                           (get-in cfg/config [:brew :formulae])
                           (get-in cfg/config [:brew :casks])))
  # Fresh machines/CI runners need explicit taps; brew info won't auto-tap.
  (def taps (distinct (filter identity (map tap-of names))))
  (each tap taps
    (printf "  tapping %s" tap)
    (flush)
    (sh/$? "brew" "tap" ,tap > ,@"")
    # Homebrew >= 7 refuses to load formulae/casks from untrusted taps;
    # `brew trust` may not exist on older versions, so ignore failure.
    (sh/$? "brew" "trust" "--tap" ,tap > ,@""))
  (each formula names
    (if (sh/$? "brew" "info" "--json=v2" "-q" ,formula > ,@"")
      (ok "formula %s" formula)
      (problem "formula not found in brew: %s" formula))))

(defn run
  [& flags]
  (def want-formulae (has-value? flags "--formulae"))
  (print "doctor: checking dotfiles consistency")
  (each p (cfg/validate cfg/config)
    (problem "dotfiles.toml: %s" p))
  (check-packages)
  (check-templates)
  (check-gitignore)
  (check-links)
  (check-exec-bits)
  (check-janet-version)
  (when want-formulae (check-formulae))
  (if (empty? problems)
    (print "doctor: all good")
    (do
      (print "")
      (each p problems (printf "  PROBLEM %s" p))
      (printf "doctor: %d problem(s)" (length problems))
      (os/exit 1))))
