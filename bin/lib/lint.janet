# Syntax/lint gate for tracked files (`make lint`, CI).
#
# Classifies files by shebang/extension and runs the appropriate
# checker. Missing tools are skipped with a fallback so the gate stays
# usable on machines without everything installed (CI installs it all).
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

(defn- pending-port?
  "Sketchybar shell scripts are pending their task-12 janet port; skip."
  [path]
  (string/find "/sketchybar/" path))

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

(defn- step
  "Run one checker over `count` files; returns 0 on success."
  [check-name count args]
  (printf "== %s (%d file(s))" check-name count)
  (def codes (sh/run* args))
  (if (zero? (first codes))
    0
    (do (eprintf "   FAILED: %s" check-name) 1)))

(defn run
  [& flags]
  (def groups (classify (tracked-files)))
  (var failures 0)
  (defn- tally [n] (set failures (+ failures n)))

  (def janet-files (groups :janet))
  (when (pos? (length janet-files))
    (tally (step "janet parse+compile" (length janet-files)
                 ["janet" (string repo-root "/bin/lib/compilecheck.janet")
                  ;janet-files])))

  (def toml-files (groups :toml))
  (when (pos? (length toml-files))
    (tally (step "toml parse" (length toml-files)
                 ["python3" "-c"
                  "import sys,tomllib\nfor f in sys.argv[1:]:\n tomllib.load(open(f,'rb'))"
                  ;toml-files])))

  (def py-files (groups :python))
  (when (pos? (length py-files))
    # compile() rather than py_compile: validates syntax without
    # writing __pycache__/*.pyc files into the working tree.
    (tally (step "python syntax" (length py-files)
                 ["python3" "-c"
                  "import sys\nfor f in sys.argv[1:]:\n compile(open(f).read(), f, 'exec')"
                  ;py-files])))

  (def sh-files (filter |(not (pending-port? $)) (groups :sh)))
  (when (pos? (length sh-files))
    (if (have? "shellcheck")
      (tally (step "shellcheck" (length sh-files)
                   ["shellcheck" "--severity=warning" ;sh-files]))
      (do
        (eprintf "warning: shellcheck not installed, falling back to sh -n")
        (each f sh-files
          (tally (step (string "sh -n " f) 1 ["sh" "-n" f]))))))

  (each f (groups :fish)
    (tally (step (string "fish -n " f) 1 ["fish" "--no-execute" f])))

  (each f (groups :zsh)
    (tally (step (string "zsh -n " f) 1 ["zsh" "-n" f])))

  (if (zero? failures)
    (print "lint: ok")
    (do
      (printf "lint: %d check(s) failed" failures)
      (os/exit 1))))
