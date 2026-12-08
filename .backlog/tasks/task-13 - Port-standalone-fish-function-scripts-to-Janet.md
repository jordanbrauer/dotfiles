---
id: TASK-13
title: Port standalone fish-function scripts to Janet
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T04:14:00Z'
labels: []
milestone: m-3
dependencies: []
ordinal: 13000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Candidates: code_open (used by kitty keybind), ghpr, gi, y, zk_add, zk_ls, zk_open, zk_present, zk_save, zk_tag_ls. Keep thin fish wrappers only where fish integration genuinely requires it (decision-4); pure scripts become janet executables on PATH.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Each candidate is either ported to janet or documented as must-stay-fish with reason
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
8/10 ported to local/.local/bin janet executables (new stow package). y + zk_open documented as must-stay-fish (shell cwd mutation). Completions preserved via fish completions dir. Verified via stubbed CLIs; interactive gum/fzf paths exercised against stubs, live use will confirm UX. ~/.local/bin now exists so fish_add_path picks it up (it skips missing dirs — that's why it was absent before).
<!-- SECTION:NOTES:END -->
