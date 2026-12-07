---
id: TASK-16
title: Janet installer prompts for and materializes secrets
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T04:23:00Z'
labels: []
milestone: m-4
dependencies:
  - TASK-11
  - TASK-15
ordinal: 16000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Extend the Janet installer: detect missing secret/overlay files, prompt interactively for values (janet-sh or raw stdin), write untracked files with correct permissions (chmod 600). Idempotent: skip files that already exist unless --force.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Fresh run prompts and writes all secrets files; re-run is a no-op
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
bin/lib/secrets.janet + make secrets. Template-driven (add a key to secrets/*.template and it gets prompted). Verified: prompts, writes 600, skips existing, --force overwrites, comment lines in templates not mistaken for keys.
<!-- SECTION:NOTES:END -->
