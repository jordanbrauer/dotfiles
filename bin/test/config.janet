# dotfiles.toml schema tests. If the config breaks, these fail loudly
# rather than surfacing as a confusing install/sync failure.

(use spork/test)

(import ../lib/config :prefix "cfg/")

(start-suite "config")

# --- the real config is valid -------------------------------------------
(assert (deep= @[] (cfg/validate cfg/config))
        "dotfiles.toml validates cleanly")

(def packages (get cfg/config :packages))
(assert (pos? (length packages)) "config declares packages")
(each p packages
  (assert (string? p) (string "package entry is a string: " p))
  (assert (os/stat (string cfg/repo-root "/" p) :mode)
          (string "package directory exists: " p)))

# --- stow settings -------------------------------------------------------
(assert (= "~" (get-in cfg/config [:stow :target])) "[stow] target is ~")
(assert (has-value? (get-in cfg/config [:stow :flags]) "--no-folding")
        "[stow] keeps --no-folding")

# --- dependencies -------------------------------------------------------
(assert (pos? (length (get-in cfg/config [:brew :formulae])))
        "brew formulae declared")
(assert (pos? (length (get-in cfg/config [:brew :casks])))
        "brew casks declared")
(assert (pos? (length (get-in cfg/config [:npm :globals])))
        "npm globals declared")
(each cmd (get cfg/config :post_install)
  (assert (and (array? cmd) (pos? (length cmd))) "post_install entries are argv arrays"))

# --- secret file mappings ----------------------------------------------
(def secret-files (cfg/secret-files))
(assert (pos? (length secret-files)) "secret files declared")
(each f secret-files
  (assert (has-value? ["fish" "env"] (get f :format))
          (string "secret format supported: " (get f :format)))
  (assert (os/stat (string cfg/repo-root "/secrets/" (get f :template)))
          (string "template exists: " (get f :template)))
  (assert (os/stat (string cfg/repo-root "/" (get f :target)) :mode)
          (string "secret target exists in repo (materialized or tracked): " (get f :target))))

# --- validation rejects bad configs ------------------------------------
(defn- problems-of [overrides]
  (def cfg (merge-into (table/clone cfg/config) overrides))
  (cfg/validate cfg))

(assert (pos? (length (problems-of {:packages @[]})))
        "empty packages rejected")
(assert (pos? (length (problems-of {:packages "config"})))
        "non-array packages rejected")
(assert (pos? (length (problems-of {:brew @{:formulae @[]}})))
        "brew without casks rejected")
(assert (pos? (length (problems-of {:secrets @{:files @[{:template "x" :target "y" :format "xml"}]}})))
        "unsupported secret format rejected")
(assert (pos? (length (problems-of {:post_install @[@[]]})))
        "empty post_install argv rejected")

(end-suite)
