# Dependency installation: brew formulae/casks, npm globals, misc setup.
# Ported from the old Makefile `install` target.

(import sh)
(import ./config :prefix "cfg/")

(def formulae (get-in cfg/config [:brew :formulae]))
(def casks (get-in cfg/config [:brew :casks]))
(def npm-globals (get-in cfg/config [:npm :globals]))
(def post-install (get cfg/config :post_install []))

(defn- step
  "Run a command, aborting the install on failure. Prints only with
  --dry-run when dry? is truthy."
  [dry? & args]
  (printf "==> %s" (string/join args " "))
  (unless dry?
    (def [code] (sh/run ;args))
    (unless (zero? code)
      (eprintf "install: step failed with code %d: %s" code (first args))
      (os/exit code))))

(defn run
  [& flags]
  (def dry? (has-value? flags "--dry-run"))
  (when dry? (print "install: dry run — commands are printed, not executed"))
  (step dry? "brew" "update")
  (step dry? "brew" "install" ;formulae)
  (step dry? "brew" "install" "--cask" ;casks)
  (step dry? "npm" "install" "-g" ;npm-globals)
  (each cmd post-install
    (step dry? ;cmd))
  (print "install: ok")
  (print "next: make secrets && make sync-check && make sync"))
