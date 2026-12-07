# Secrets materialization (backlog decision-2, task-16).
#
# Templates in <repo>/secrets/ declare the required keys; this module
# prompts for values and writes the untracked, repo-resident target
# files (stowed into place by `make sync`). Existing files are skipped
# unless --force is given.

(import ./config :prefix "cfg/")

(def templates-dir (string cfg/repo-root "/secrets"))

(defn targets
  "Secret targets from dotfiles.toml, with absolute paths and keyword formats."
  []
  (seq [f :in (cfg/secret-files)]
    {:template (get f :template)
     :target (string cfg/repo-root "/" (get f :target))
     :format (keyword (get f :format))}))

(defn- gitconfig-local
  []
  (string cfg/repo-root "/" (get-in cfg/config [:secrets :gitconfig_local])))

(defn keys-from-template
  "Extract KEY names from a template's `set -gx KEY \"\"` or `KEY=` lines.
  Pure: takes template text and :fish/:env format."
  [text format]
  # Both patterns anchor at line start; env keys must look like
  # KEY= (uppercase/underscore), which excludes comment lines.
  (def patt (case format
              :fish ~(sequence "set -gx " (capture (some (if-not :s 1))) " \"")
              :env ~(sequence (capture (sequence (range "AZ")
                                                  (any (range "AZ" "09" "__"))))
                              "=")))
  (seq [line :in (string/split "\n" text)
        :let [m (peg/match patt line)]
        :when m]
    (first m)))

(defn- ask
  [key]
  (prin (string "  " key ": "))
  (flush)
  (string/trim (or (getline) "")))

(defn- escape-fish
  [value]
  (->> value
       (string/replace-all "\\" "\\\\")
       (string/replace-all "\"" "\\\"")))

(defn- write-file-600
  [target buf]
  (with [f (file/open target :w)]
    (file/write f buf))
  (os/chmod target 384) # 0600
  (printf "  wrote %s (mode 600)" target))

(defn- write-target
  [{:template template :target target :format format} force]
  (if (and (not force) (os/stat target))
    (printf "  exists, skipping: %s" target)
    (do
      (def keys (keys-from-template (slurp (string templates-dir "/" template)) format))
      (printf "  prompting for %d keys -> %s" (length keys) target)
      (def buf @"# Written by 'dotfiles secrets' — untracked, do not commit.\n")
      (each key keys
        (def value (ask key))
        (case format
          :fish (buffer/push buf (string/format "set -gx %s \"%s\"\n" key (escape-fish value)))
          :env (buffer/push buf (string key "=" value "\n"))))
      (write-file-600 target buf))))

(defn- ensure-gitconfig-local
  [force]
  (def gc-local (gitconfig-local))
  (if (and (not force) (os/stat gc-local))
    (printf "  exists, skipping: %s" gc-local)
    (do
      (with [f (file/open gc-local :w)]
        (file/write f "# Machine-local git state — untracked, included by ~/.gitconfig.\n"))
      (os/chmod gc-local 384) # 0600
      (printf "  wrote %s (mode 600)" gc-local))))

(defn run
  [& flags]
  (def force (has-value? flags "--force"))
  (when force (print "  --force given: existing files will be overwritten"))
  (print "secrets: materializing untracked files")
  (each t (targets) (write-target t force))
  (ensure-gitconfig-local force)
  (print "secrets: done — run 'make sync' to (re)link, then restart your shell"))
