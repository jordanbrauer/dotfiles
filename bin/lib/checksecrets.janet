# Pre-push secret sweep.
#
# Harvests secret VALUES from the untracked local files (never tracked,
# never printed), then greps every commit tree for them. Exits 1 if any
# current secret appears anywhere in history — the gate that catches an
# accidental `git add -A` before it ships.
#
# NB: one `git grep` process per secret, no chunking/tempfile machinery.

(import sh)
(import ./config :prefix "cfg/")

(def repo-root cfg/repo-root)
(def min-length 12) # ignore short/empty values (config noise)

(defn- lines
  [path]
  (string/split "\n" (slurp path)))

(defn parse-fish-secrets
  "Parse `set -gx KEY \"value\"` lines. Pure: takes file text."
  [text]
  (seq [line :in (string/split "\n" text)
          :let [m (peg/match ~(sequence "set -gx "
                                        (capture (some (if-not :s 1)))
                                        " \""
                                        (capture (to "\"")))
                              line)]
          :when m]
      {:name (first m) :value (last m)}))

(defn parse-env-secrets
  "Parse KEY=value lines. Pure: takes file text."
  [text]
  (seq [line :in (string/split "\n" text)
          :let [m (peg/match ~(sequence (capture (some (range "AZ" "09" "__"))) "="
                                        (capture (to -1)))
                              line)]
          :when m]
      {:name (first m) :value (last m)}))

(defn parse-gitconfig-secrets
  "String values >= min-length from gitconfig text. Pure: takes file text."
  [text]
  (seq [line :in (string/split "\n" text)
          :let [m (peg/match ~(sequence (capture (some (if-not "=" 1))) "=" (capture (to -1)))
                             line)]
          :when m
          :let [name (string/trim (m 0))]
          :let [value (string/trim (m 1))]
          :when (and (not (string/has-prefix? "#" name))
                     (>= (length value) min-length))]
    {:name (string "gitconfig:" name) :value value}))

(defn- read-or-empty
  [path]
  (if (os/stat path) (slurp path) ""))

(defn fish-secrets
  "Fish secrets from a file path (empty when absent)."
  [path]
  (parse-fish-secrets (read-or-empty path)))

(defn env-secrets
  "Env secrets from a file path (empty when absent)."
  [path]
  (parse-env-secrets (read-or-empty path)))

(defn gitconfig-secrets
  "Gitconfig-local secrets from a file path (empty when absent)."
  [path]
  (parse-gitconfig-secrets (read-or-empty path)))

(defn- all-secrets
  []
  (def out @[])
  (def parsers {:fish fish-secrets :env env-secrets})
  (each f (cfg/secret-files)
    (def path (string repo-root "/" (get f :target)))
    (def parser (get parsers (keyword (get f :format))))
    (when parser
      (each s (parser path)
        (when (>= (length (s :value)) min-length)
          (array/push out s)))))
  (when-let [gc (get-in cfg/config [:secrets :gitconfig_local])]
    (each s (gitconfig-secrets (string repo-root "/" gc))
      (when (>= (length (s :value)) min-length)
        (array/push out s))))
  out)

(defn- history-commits
  []
  (def out (sh/$<_ "git" "-C" ,repo-root "rev-list" "--all"))
  (if (empty? out) [] (filter |(not (empty? $)) (string/split "\n" out))))

(defn- grep-history
  "Return commit:path lines where value appears; empty if not found.
  git grep exits 1 on no-match, so check $? and read the captured buffer."
  [value commits]
  (def buf @"")
  (if (sh/$? "git" "-C" ,repo-root "grep" "-l" "-F" "--" ,value ;commits > ,buf)
    (filter |(not (empty? $)) (string/split "\n" buf))
    []))

(defn run
  [& flags]
  (def secrets (all-secrets))
  (when (empty? secrets)
    (print "check-secrets: no local secret files found — nothing to sweep")
    (os/exit 0))
  (def commits (history-commits))
  (printf "check-secrets: sweeping %d commits for %d secrets"
          (length commits) (length secrets))
  (var bad 0)
  (each s secrets
    (def hits (grep-history (s :value) commits))
    (when (not (empty? hits))
      (++ bad)
      (printf "  FOUND: %s appears in history:" (s :name))
      (each line (slice hits 0 (min 5 (length hits)))
        (printf "    %s" line))
      (when (> (length hits) 5)
        (printf "    ... and %d more" (- (length hits) 5)))))
  (if (zero? bad)
    (print "check-secrets: clean — safe to push")
    (do
      (printf "check-secrets: %d secret(s) found in history — do NOT push; rewrite history first (git filter-repo --replace-text)" bad)
      (os/exit 1))))
