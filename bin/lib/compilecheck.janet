#!/usr/bin/env janet
# Parse + compile janet sources without executing them.
# Used by bin/lib/lint.janet. Wrapping the source in (do ...) makes
# `parse` read every top-level form, so trailing syntax errors surface.

(defn main
  [& args]
  (def failures @[])
  (each path (drop 1 args)
    (def [ok err] (protect (compile (parse (string "(do\n" (slurp path) "\n)")))))
    (unless ok (array/push failures [path err])))
  (each [path err] failures
    (eprintf "%s: %s" path (string err)))
  (os/exit (if (empty? failures) 0 1)))
