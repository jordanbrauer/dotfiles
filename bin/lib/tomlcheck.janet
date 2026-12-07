#!/usr/bin/env janet
# Parse every tracked TOML file (used by bin/lib/lint.janet and `make lint`).
# Replaces the previous python3 + tomllib step.

(import tomlin)
(import sh)

(defn main
  [& args]
  (def files (drop 1 args))
  (def failures @[])
  (each f files
    (def [ok err] (protect (tomlin/toml->janet (slurp f))))
    (unless ok (array/push failures [f err])))
  (each [f err] failures
    (eprintf "%s: %s" f (string err)))
  (os/exit (if (empty? failures) 0 1)))
