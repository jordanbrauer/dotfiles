---
id: TASK-17
title: Migrate existing keys into the new secrets layout
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T04:23:00Z'
labels: []
milestone: m-4
dependencies:
  - TASK-2
  - TASK-15
ordinal: 17000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Move the keys stashed in task-2 from their temporary location into the layout defined in task-15; verify fish (and non-fish contexts) pick them up; remove any leftover plaintext copies.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Keys live only in the final untracked location(s)
- [ ] #2 Tools using the keys work
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Migrated real OPENAI/ANTHROPIC/LINEAR keys from the task-2 stash (~/.config/fish/secrets.fish real file) into the repo-resident layout; stash deleted; stow now links both files. Verified lengths match in fish AND zsh (via secrets.env). All three secret paths git-ignored (check-ignore verified).
<!-- SECTION:NOTES:END -->
