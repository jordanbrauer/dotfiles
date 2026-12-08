---
id: decision-1
title: Janet orchestrates stow; stow remains the symlink engine
date: '2026-12-07T03:46:00Z'
status: accepted
---
## Context

`make sync` currently shells out to GNU stow directly from the Makefile. We are moving all orchestration to Janet. Options were: pure-Janet symlinking (drop stow), Janet wrapping stow, or a hybrid.

## Decision

Janet scripts own the orchestration (package lists, targets, install steps) and invoke GNU stow for the actual linking, using the `janet-sh` package (github.com/andrewchambers/janet-sh) for shell-out ergonomics. The Makefile becomes a thin wrapper that calls Janet.

## Consequences

- Stow remains a dependency (brew install list keeps it) and keeps handling conflict detection/folding edge cases.
- Native Janet linking can be revisited later as a follow-up once orchestration is proven.
- All stow invocations (including the nushell Application Support special-case until M3 removes it) live in Janet code, not Make.
