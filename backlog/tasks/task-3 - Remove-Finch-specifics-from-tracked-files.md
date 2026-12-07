---
id: TASK-3
title: Remove Finch-specifics from tracked files
status: Done
assignee: []
created_date: '2026-12-07T03:46:00Z'
updated_date: '2026-12-07T03:56:00Z'
labels: []
milestone: m-0
dependencies: []
ordinal: 3000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
sketchybar/plugins/k8s.sh (finch-eks ARN trimming), zk/templates/{meeting,interview,ticket}.md (finch tags/links), starship.toml (commented finch module), code/code.toml (default = finch-api), nushell/login.nu (sources ~/.finch/finch.nu — whole file likely goes), git/.gitconfig includeIf finch block, .gitignore finch entries. Verify with: grep -ri finch --exclude-dir=.git .
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 grep -ri finch over tracked files returns nothing
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Removed via commit 59c4dd6 + discarded finch hunks in 6 files. git grep -ri finch over tracked files: clean. backlog/ docs mention finch only as historical record of the removal work.
<!-- SECTION:NOTES:END -->
