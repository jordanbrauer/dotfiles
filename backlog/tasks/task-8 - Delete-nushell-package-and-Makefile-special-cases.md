---
id: TASK-8
title: Delete nushell package and Makefile special-cases
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T04:01:00Z'
labels: []
milestone: m-2
dependencies:
  - TASK-2
  - TASK-7
ordinal: 8000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Remove config/.config/nushell/ entirely, the Makefile stow special-case into ~/Library/Application Support/nushell, nushell+vivid(?) from make install, and README nushell references. Blocked until keys are extracted (task-2) and nu invocations verified gone (task-7).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No nushell config remains in repo or Makefile
- [ ] #2 make sync-check runs clean without the special-case
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Deleted nushell package (incl. env.nu working copy — keys already safe in ~/.config/fish/secrets.fish), Makefile special-case + brew entry, README refs. Removed dangling symlinks in ~/Library/Application Support/nushell; left inert local leftovers there (history.txt, *.bak — no keys present) for user to trash. make sync-check passes.
<!-- SECTION:NOTES:END -->
