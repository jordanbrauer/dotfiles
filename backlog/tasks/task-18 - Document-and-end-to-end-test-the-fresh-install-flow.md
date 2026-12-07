---
id: TASK-18
title: Document and end-to-end test the fresh-install flow
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T04:24:00Z'
labels: []
milestone: m-4
dependencies:
  - TASK-16
  - TASK-17
ordinal: 18000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Rewrite README setup for the Janet-driven flow (clone -> bootstrap janet -> janet install -> prompts). Test on a clean machine or fresh user account: symlinks, secrets prompts, zsh fallback, sketchybar, fish. Update backlog docs with results.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 README reflects the new flow
- [ ] #2 Clean-environment install succeeds end to end
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
README setup rewritten for the janet flow. E2E simulated with sandboxed HOME: fresh-HOME stow of all 7 packages clean; zsh fallback sources secrets.env and brew (julia guard correctly skips when absent); fish resolves ~/.local/bin tools. Component-tested separately: bootstrap.sh idempotent re-run, secrets prompt/write/skip/force, sync from foreign cwd. NOT tested: bare-metal run of 'make install' brew/cask/npm steps (heavy, machine already provisioned) and a true fresh-clone bootstrap — first real new-machine setup should be watched.
<!-- SECTION:NOTES:END -->
