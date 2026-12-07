---
id: decision-5
title: Port the python test harness to janet using Tomlin (TOML)
date: '2026-12-07T18:18:00Z'
status: accepted
---
## Context

`tests/test_television.py` was the last python in the repo (task-20). It validated
cable channel TOML and bash command syntax, which requires a TOML parser — and janet
has no stdlib one. Options were: keep python (already installed), hand-roll a TOML
subset, or use a vetted janet TOML library.

## Decision

Port the harness to janet (`bin/test/television.janet`) using
[Tomlin](https://github.com/pyrmont/tomlin) — a TOML 1.0.0 parser with a published
conformance suite — pinned by commit in `bin/project.janet`. `make lint`'s TOML
validation uses Tomlin too (`bin/lib/tomlcheck.janet`), so python3 is no longer on
the lint/test path.

## Consequences

- `make test` is now janet-only: 20 parsing/secret tests + 315 channel assertions.
- One more pinned janet dependency (tomlin) — bump deliberately after testing.
- Tomlin decodes TOML keys as keywords (`:shell`); python's tomllib used strings.
- python stays in the brew install list as a general-purpose tool, but nothing in
  this repo depends on it.
