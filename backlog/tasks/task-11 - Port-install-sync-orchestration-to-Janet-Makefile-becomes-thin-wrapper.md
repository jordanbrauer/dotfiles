---
id: TASK-11
title: Port install/sync orchestration to Janet; Makefile becomes thin wrapper
status: To Do
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T03:55:00Z'
labels: []
milestone: m-3
dependencies:
  - TASK-9
ordinal: 11000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Move Makefile logic into Janet using janet-sh: package list, stow invocation (--no-folding, target HOME), sync-check (simulate+verbose), brew bundle of formulae/casks, npm global installs, bat cache --build. Makefile targets (sync, sync-check, install, help) just call janet. BOOTSTRAP (user decision 2026-12-07): a small POSIX-compliant shell script (bootstrap.sh) installs Homebrew if missing, then janet/jpm, then hands off to the Janet installer — same pattern as Homebrew's own install script. Makefile may also delegate to it.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 make sync / sync-check / install behave identically via Janet
- [ ] #2 No stow/brew logic remains in the Makefile beyond calling janet
<!-- AC:END -->
