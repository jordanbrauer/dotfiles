# Syntax/lint gate for tracked files (`make lint`, CI).
#
# Classifies files by shebang/extension and runs the appropriate
# checker. Missing tools are skipped with a warning so the gate stays
# usable on machines that don't have everything installed (CI installs
# shellcheck/taplo-equivalents explicitly).
#
# Note: janet has no linter; we parse + compile without executing, which
# catches syntax and macro-expansion errors (unknown globals surface at
# runtime and are not caught here).

(import sh)
(import ./sync :prefix "sync/")

(def repo-root sync/repo-root)

(defn shebang-language
  "Classify a script by its first line. Returns :janet, :fish, :zsh,
  :python, or :sh. Returns nil for non-script first lines."
  [first-line]
  (when (and first-line (string/has-prefix? "#!" first-line))
    (cond
      (string/find "janet" first-line) :janet
      (string/find "fish" first-line) :fish
      (string/find "zsh" first-line) :zsh
      (string/find "python" first-line) :python
      (or (string/find "bash" first-line)
          (string/find "sh" first-line)) :sh)))

(defn- first-line
  [path]
  (with [f (file/open path :r)]
    (when f (file/read f :line))))

(defn- tracked-files
  []
  (filter |(not (empty? $))
          (string/split "\n" (sh/$<_ "git" "-C" ,repo-root "ls-files"))))

(defn- have?
  [exe]
  (not (empty? (sh/$<_ "sh" "-c" (string "command -v " exe)))))

(defn- classify
  "Group tracked files by the checker that applies."
  [files]
  (def groups @{:janet @[] :fish @[] :zsh @[] :sh @[] :python @[] :toml @[]})
  (each f files
    (def path (string repo-root "/" f))
    (def lang (shebang-language (first-line path)))
    (cond
      lang (array/push (groups lang) path)
      (string/has-suffix? ".toml" f) (array/push (groups :toml) path)
      (string/has-suffix? ".py" f) (array/push (groups :python) path)))
  groups)

(defn- pending-port?
  "Sketchybar shell scripts are pending their task-12 janet port; skip."
  [path]
  (string/find "/sketchybar/" path))

(defn- step
  "Run one checker; returns 0 on success."
  [check-name args]
  (printf "== %s (%d file(s))" check-name (- (length args) 1))
  (def codes (sh/run* args))
  (if (zero? (first codes))
    0
    (do (eprintf "   FAILED: %s" check-name) 1)))

(defn run
  [& flags]
  (def groups (classify (tracked-files)))
  (var failures 0)
  (defn- pending-port?
  "Sketchybar shell scripts are pending their task-12 janet port; skip."
  [path]
  (string/find "/sketchybar/" path))

(defn- step-count [n] (set failures (+ failures n)))

  (when (pos? (length (groups :janet)))
    (step-count (step "janet parse+compile"
                      ["janet" (string repo-root "/bin/lib/compilecheck.janet")
                       ;(groups :janet)])))

  (when (pos? (length (groups :toml)))
    (step-count (step "toml parse"
                      ["python3" "-c"
                       "import sys,tomllib\nfor f in sys.argv[1:]:\n tomllib.load(open(f,'rb'))"
                       ;(groups :toml)])))

  (when (pos? (length (groups :python)))
    (step-count (step "python compile"
                      ["python3" "-m" "py_compile" ;(groups :python)])))

  (when (pos? (length (groups :sh)))
    (if (have? "shellcheck")
      (do
        (def sh-files (filter |(not (pending-port? $)) (groups :sh)))
        (when (pos? (length sh-files))
          (step-count (step "shellcheck"
                            ["shellcheck" "--severity=warning" ;sh-files]))))
      (do
        (eprintf "warning: shellcheck not installed, falling back to sh -n")
        (each f (groups :sh)
          (step-count (step (string "sh -n " f) ["sh" "-n" f]))))))

  (when (pos? (length (groups :fish)))
    (each f (groups :fish)
      (step-count (step (string "fish -n " f) ["fish" "--no-execute" f]))))

  (when (pos? (length (groups :zsh)))
    (each f (groups :zsh)
      (step-count (step (string "zsh -n " f) ["zsh" "-n" f]))))

  (if (zero? failures)
    (print "lint: ok")
    (do
      (printf "lint: %d check(s) failed" failures)
      (os/exit 1))))
