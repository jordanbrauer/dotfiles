---
id: TASK-4
title: Remove local-only Finch files
status: Done
assignee: []
created_date: '2026-12-07T03:46:00Z'
updated_date: '2026-12-07T03:56:00Z'
labels: []
milestone: m-0
dependencies: []
ordinal: 4000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Untracked/gitignored Finch artifacts: config/.config/fish/completions/finch.fish, config/.config/television/cable/finch-*.toml. Also confirm nothing else under ~/.finch is referenced by remaining configs.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No finch references remain in local config dirs
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
finch.fish completions, finch television channels, and ~/.finch were already removed locally. Full ~/.config sweep: no finch references remain (excluding fish_variables noise).
<!-- SECTION:NOTES:END -->
