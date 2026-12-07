---
id: decision-6
title: Declarative dotfiles.toml instead of hardcoded lists
date: '2026-12-07T20:45:00Z'
status: accepted
---
## Context

Stow packages, brew formulae/casks, npm globals, and secret file mappings lived
as hardcoded janet lists (previously in the Makefile). Adding a tool meant editing
code in the right place, and nothing validated the lists against the repo.

## Decision

A root `dotfiles.toml` is the single source of truth, loaded and validated by
`bin/lib/config.janet` (Tomlin, already pinned). Keys: `packages`, `[stow]`
target/flags, `[brew]` formulae/casks, `[npm]` globals, `post_install` argv
arrays, `[[secrets.files]]` (template/target/format), `[secrets] gitconfig_local`.
`make doctor` validates the schema and cross-checks reality; `make lint` parses it;
`make install-check` shows what install would run.

## Consequences

- Adding a package/dependency/tool is a TOML edit, not a code edit.
- `config` is loaded at import time, so a broken dotfiles.toml fails loudly and
  immediately (tests + doctor catch it before CI).
- TOML ordering matters: top-level keys must precede table headers, and a
  super-table header (`[secrets]`) must precede its array-of-tables entries.
- Janet gotcha: keyword-in-head-position (`(:keys s)`) is not a plain get —
  use `(get s :keys)`; structs/tables in head position (`(s :keys)`) are fine.
