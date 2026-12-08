---
id: doc-1
title: Dotfiles modernization plan
type: specification
created_date: '2026-12-07'
---

# Dotfiles modernization plan

## Goal

Modernize this dotfiles repo: move scripting/orchestration to Janet, delete
dead configurations (vim/neovim/bash/nushell), finish the nushell→fish
migration, remove all Finch-specific configuration, and establish a
secrets/overlay story that makes fresh installs reproducible.

Tracked via backlog milestones M1–M5; key choices recorded in decision-1
through decision-4.

## Current-state findings (survey 2026-12-07)

- **Symlinking:** `Makefile` runs GNU stow over packages `vim config todo git
  nb misc`, plus a special-case stow of `nushell` into
  `~/Library/Application Support/nushell`.
- **Shells:** fish is primary. Kitty keybinds and the Helix yazi keybind
  already invoke `fish -c ...` — the nushell→fish migration is mostly done in
  those spots. Remaining nushell surface: the whole `config/.config/nushell/`
  tree, the Makefile special-case, `make install` entries, README mentions.
- **Finch remnants (tracked):** `sketchybar/plugins/k8s.sh`,
  `zk/templates/{meeting,interview,ticket}.md`, `starship.toml` (commented
  module), `code/code.toml` (`default = 'finch-api'`), `nushell/login.nu`
  (sources `~/.finch/finch.nu`), `git/.gitconfig` includeIf, `.gitignore`
  entries. **Local-only:** `fish/completions/finch.fish`, television
  `finch-*.toml` channels.
- **Secrets:** `OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, `LINEAR_API_KEY` exist
  ONLY in the uncommitted working copy of `nushell/env.nu`. HEAD is clean.
  ⚠️ These must be extracted before any nushell deletion.
- **Working tree:** 13 modified files (+115/−33) uncommitted at survey time.
- **Empty-ish packages:** `vim/` (just `.vimrc`), `misc/` (`.hushlogin`),
  `nb/` (`.nbrc`), `todo/` (todo.txt actions + cfg).

## Milestones

1. **M1 — Repo triage & Finch excision.** Triage/commit the uncommitted
   working tree, extract secrets to safety, remove all Finch-specifics.
2. **M2 — Dead config cleanup + zsh fallback.** Delete vim/neovim/bash and
   other abandoned configs; add bare-minimum zsh (decision-3).
3. **M3 — Finish nushell→fish.** Verify no remaining `nu` invocations; delete
   the nushell package, Makefile special-case, install entries, README refs.
4. **M4 — Janet tooling.** Bootstrap Janet project; port install/sync
   orchestration (wrapping stow via janet-sh, decision-1), sketchybar plugins,
   standalone fish-function scripts, and misc scripts. Makefile becomes a thin
   wrapper.
5. **M5 — Secrets & overlays.** Untracked-secrets layout + installer prompts
   (decision-2); migrate existing keys; document and test fresh-install flow.

## Risks / open questions

- **Secret loss:** deleting nushell before extracting keys loses them (they
  exist nowhere else). Fenced by an M1 task.
- **Sketchybar + Janet:** needs a spike to confirm sketchybar happily executes
  `#!/usr/bin/env janet` plugins (expected fine — plugins are just
  executables — but verify performance/startup cost).
- **Fish-function ports:** some functions may need to stay fish for
  completion/env integration; port only what's genuinely standalone
  (decision-4).
- **Uncommitted work:** some of the 13 modified files may themselves be
  Finch-related or secret-bearing; triage carefully, never `git add -A`.
- **New machine bootstrap:** Janet must be installed before the Janet
  installer can run — chicken/egg. `make install` (or a bootstrap target)
  must install janet/jpm via brew first.
