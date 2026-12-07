# Dependency installation: brew formulae/casks, npm globals, misc setup.
# Ported from the old Makefile `install` target.

(import sh)

(def formulae
  ["node" "php" "go" "python" "fnm" "jq" "xsv" "bat" "fzf" "bottom"
   "glow" "ripgrep" "fd" "stow" "code-minimap" "fish" "vivid" "starship"
   "hurl" "vhs" "gum" "helix" "lazygit" "lazydocker" "zk" "jrnl"
   "todo-txt" "yazi" "gh" "biome" "lua" "luarocks" "lua-language-server"
   "zoxide" "tree" "hledger" "git-delta" "television" "direnv" "marksman"
   "nb" "slides" "pgcli" "yq" "just" "beads" "janet"
   "felixkratz/formulae/sketchybar" "felixkratz/formulae/borders"
   "webstonehq/tap/tuxedo"])

(def casks
  ["nikitabobko/tap/aerospace" "kitty" "1password-cli" "font-sf-pro"])

(def npm-globals
  ["intelephense" "typescript" "typescript-language-server" "ts-node"
   "vscode-langservers-extracted"])

(defn- step
  "Run a command, aborting the install on failure."
  [& args]
  (printf "==> %s" (string/join args " "))
  (def [code] (sh/run ;args))
  (unless (zero? code)
    (eprintf "install: step failed with code %d: %s" code (first args))
    (os/exit code)))

(defn run
  []
  (step "brew" "update")
  (step "brew" "install" ;formulae)
  (step "brew" "install" "--cask" ;casks)
  (step "npm" "install" "-g" ;npm-globals)
  (step "bat" "cache" "--build")
  (print "install: ok")
  (print "next: run 'make sync-check', review, then 'make sync'"))
