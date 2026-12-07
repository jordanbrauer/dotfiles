---
id: decision-4
title: >-
  Convert all script-like code to Janet (sketchybar, fish-fn scripts, install
  logic, misc)
date: '2026-12-07T03:46:00Z'
status: accepted
---
## Context

The repo contains shell scripts in several places: sketchybar plugins (`*.sh`), standalone fish functions that are really scripts (code_open, ghpr, gi, y, zk_*), Makefile install/sync logic, and misc scripts (todo actions, tests, television channel commands).

## Decision

Convert all script-like code to Janet where feasible: (1) install/sync orchestration, (2) sketchybar plugins (pending a spike confirming sketchybar accepts `#!/usr/bin/env janet` executables), (3) standalone fish functions — keeping thin fish wrappers only where fish integration (completions, abbreviations, env) genuinely requires fish, (4) misc scripts discovered during inventory.

## Consequences

- Janet + jpm become hard dependencies; add to install list.
- Fish config proper (config.fish, conf.d) stays fish — only script-like functions move.
- A full script inventory task in M4 catches anything missed.
