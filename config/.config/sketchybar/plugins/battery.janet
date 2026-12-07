#!/usr/bin/env janet
#
# Spike (backlog task-10): janet port of battery.sh.
# Sketchybar runs plugins as plain executables; janet treats the
# shebang line as a comment.

(import sh)

(def batt (sh/$<_ "pmset" "-g" "batt"))

# peg/match is anchored at position 0; the (any (if-not P 1)) prefix
# scans forward one byte at a time until P (digits + "%") matches.
(def percentage
  (first (peg/match ~(sequence
                       (any (if-not (sequence (capture (some :d)) "%") 1))
                       (capture (some :d))
                       "%")
                     batt)))

(when (nil? percentage)
  (os/exit 0))

(def pct (scan-number percentage))
(def charging (not (nil? (string/find "AC Power" batt))))

(def icon
  (cond
    charging "􀢋"
    (>= pct 90) "􀛨"
    (>= pct 60) "􀺸"
    (>= pct 30) "􀺶"
    (>= pct 10) "􀛩"
    "􀛪"))

(def name (os/getenv "NAME" "battery"))

(sh/run* ["sketchybar" "--set" name
          (string "icon=" icon)
          (string "label=" (string pct) "%")])
