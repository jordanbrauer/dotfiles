# Pure-logic regression tests (make test / CI).
# Run with `jpm test` from bin/ or `janet bin/test/parsing.janet`.

(use spork/test)

(import ../lib/secrets :prefix "secrets/")
(import ../lib/checksecrets :prefix "cs/")
(import ../lib/lint :prefix "lint/")
(import ../../config/.config/television/scripts/pg-service :prefix "pg/")

(start-suite "parsing")

# --- secrets template parsing -------------------------------------------
(def fish-template
  ``# comment with KEY_LOOKALIKE= inside
  set -gx OPENAI_API_KEY ""
  set -gx LINEAR_API_KEY ""
  ``)
(assert (deep= @["OPENAI_API_KEY" "LINEAR_API_KEY"]
               (secrets/keys-from-template fish-template :fish))
        "fish template keys")

(def env-template
  ``# comment KEY_IN_COMMENT=
  OPENAI_API_KEY=
  ANTHROPIC_API_KEY=
  ``
)
(assert (deep= @["OPENAI_API_KEY" "ANTHROPIC_API_KEY"]
               (secrets/keys-from-template env-template :env))
        "env template keys ignore comments")

# --- secret value parsing ------------------------------------------------
(def fish-secrets
  ``set -gx A_KEY "value-one"
  set -gx B_KEY "value-two"
  ``)
(assert (deep= @[{:name "A_KEY" :value "value-one"} {:name "B_KEY" :value "value-two"}]
               (cs/parse-fish-secrets fish-secrets))
        "fish secret parsing")

(def env-secrets
  ``# a comment
  A_KEY=value-one
  B_KEY=value-two
  ``)
(assert (deep= @[{:name "A_KEY" :value "value-one"} {:name "B_KEY" :value "value-two"}]
               (cs/parse-env-secrets env-secrets))
        "env secret parsing skips comments")

(def gitconfig
  ``# comment
  [coderabbit]
	machineId = cli/0123456789abcdef
  [short]
	note = small
  ``)
(def git-parsed (cs/parse-gitconfig-secrets gitconfig))
(assert (= 1 (length git-parsed)) "gitconfig: short values filtered")
(assert (= "gitconfig:machineId" ((first git-parsed) :name))
        "gitconfig: name is trimmed section-less key")
(assert (= "cli/0123456789abcdef" ((first git-parsed) :value))
        "gitconfig: value is trimmed")

# --- ini parser ----------------------------------------------------------
(def ini
  ``[prod-db]
  host=db.example.com
  port=5432

  [other]
  host = spaced.example.com
  ``
)
(assert (= "db.example.com" (pg/ini-get ini "prod-db" "host")) "ini: basic")
(assert (= "5432" (pg/ini-get ini "prod-db" "port")) "ini: port")
(assert (= "spaced.example.com" (pg/ini-get ini "other" "host"))
        "ini: spaces around =")
(assert (nil? (pg/ini-get ini "prod-db" "dbname")) "ini: missing key")
(assert (nil? (pg/ini-get ini "nope" "host")) "ini: missing section")

# --- shebang classification ---------------------------------------------
(assert (= :janet (lint/shebang-language "#!/usr/bin/env janet")) "shebang janet")
(assert (= :fish (lint/shebang-language "#!/opt/homebrew/bin/fish")) "shebang fish")
(assert (= :zsh (lint/shebang-language "#!/bin/zsh")) "shebang zsh (not sh)")
(assert (= :sh (lint/shebang-language "#!/bin/sh")) "shebang sh")
(assert (= :sh (lint/shebang-language "#!/usr/bin/env bash")) "shebang bash")
(assert (= :python (lint/shebang-language "#!/usr/bin/env python3")) "shebang python")
(assert (nil? (lint/shebang-language "not a shebang")) "non-shebang is nil")
(assert (nil? (lint/shebang-language nil)) "nil first line is nil")

(end-suite)
