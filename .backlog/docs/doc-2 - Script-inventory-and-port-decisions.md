---
id: doc-2
title: Script inventory and port decisions
type: other
created_date: '2026-12-07'
---

# Script inventory and port decisions

Full sweep of every script in the repo (task-14), with the port/keep
decision per decision-4. Status column reflects state after tasks 9–14.

## Ported to Janet ✅

| Script | Now | Notes |
|---|---|---|
| Makefile install/sync logic | `bin/dotfiles.janet` + `bin/lib/*` | task-11; Makefile is a thin wrapper |
| `fish/functions/code_open.fish` | `local/.local/bin/code_open` | task-13 |
| `fish/functions/ghpr.fish` | `local/.local/bin/ghpr` | task-13 |
| `fish/functions/gi.fish` | `local/.local/bin/gi` | task-13 |
| `fish/functions/zk_{add,ls,present,save,tag_ls}.fish` | `local/.local/bin/zk_*` | task-13; zk_present/zk_tag_ls parse JSON natively (no jq) |
| `sketchybar/plugins/battery.sh` | `plugins/battery.janet` | task-10 spike; .sh still wired until task-12 |
| `television/scripts/beads-list.sh` | `scripts/beads-list` | drops jq |
| `television/scripts/pg-{connect,dsn}.sh` | `scripts/pg-{connect,dsn}` + `pg-service.janet` | drops yq; tiny INI parser |
| `television/scripts/pi-sessions-{list,preview}.py` | `scripts/pi-sessions-{list,preview}` | drops python3 |
| `television/scripts/pi-sessions-open.sh` | `scripts/pi-sessions-open` | drops embedded python |
| `todo/.todo.actions.d/{morning,eod,scrum,nav}` | same paths, janet | nav simplified to macOS `open` (was a cross-platform browser zoo) |

## Kept as-is (with reason) 📌

| Script | Why |
|---|---|
| `fish/functions/y.fish` | Mutates the *shell's* cwd after yazi exits — only possible in-shell |
| `fish/functions/zk_open.fish` | Calls `y` (above) |
| `fish/config.fish`, `conf.d/*` | Fish configuration proper, not scripts (decision-4) |
| `nb/.nbrc` | nb's own bash config format, sourced by nb |
| ~~`tests/test_television.py`~~ | **Ported later** to `bin/test/television.janet` using Tomlin (decision-5); python removed from the test/lint path |
| `television/cable/*.toml` channel commands | Bash by design (README "Television action safety"); they invoke the ported helper scripts |
| `bin/bootstrap.sh` | POSIX sh *by design* — it must run before janet exists (task-11) |
| `zsh/.zprofile`, `.zshrc` | zsh config, bare by design (decision-3) |

## Pending — task-12 (sketchybar) ⏳

`sketchybarrc`, `colors.sh`, `globalstyles.sh`, `icons.sh`, `items/*.sh`
(8), `plugins/{calendar,cpu,front_app,k8s,memory,space,volume}.sh` —
port in task-12 with live-bar verification (battery.janet already done).

## Janet gotchas encountered (for future ports)

- `sh/run` DSL: bare symbols are quoted — interpolate variables with `,expr`; `^` is string-concat, NOT stderr redirect (no stderr redirect exists — use `sh -c "... 2>/dev/null"` when needed)
- `peg/match` anchors at position 0 — use `(any (if-not P 1))` skip-scan or `peg/find`
- `protect` returns `[ok value]`, not the value
- `slice` is strict about bounds (unlike Python) — clamp with `min`
- `os/date` fields are 0-indexed (`:month`, `:month-day`); second arg is a *local-time* flag (omit for UTC)
- `string/has-prefix?`/`has-suffix?` (not starts/ends-with?); `string/replace` arg order is `(patt subst str)` — mind `->` vs `->>`
- janet escapes: `\e` for ESC (`\033` is NUL + "33"!); `0` is truthy; `while` condition `def`s aren't visible in the body
- janet-sh `sh/run`/`$?` DSL: bare symbols are **quoted as literals** — interpolate variables with `,expr` (bit me twice)
- `[...]` is a tuple, `@[...]` an array — `deep=` between them is always false
- `os/stat :mode` returns a type keyword (:file/:directory), not permission bits; use `test -x` for exec checks
- Tomlin decodes TOML keys as **keywords** (`:shell`), unlike python's tomllib (strings)
