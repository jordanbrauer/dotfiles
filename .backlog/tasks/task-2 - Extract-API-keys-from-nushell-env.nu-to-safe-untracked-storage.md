---
id: TASK-2
title: Extract API keys from nushell/env.nu to safe untracked storage
status: Done
assignee: []
created_date: '2026-12-07T03:46:00Z'
updated_date: '2026-12-07T03:55:00Z'
labels: []
milestone: m-0
dependencies: []
ordinal: 2000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
OPENAI_API_KEY, ANTHROPIC_API_KEY, LINEAR_API_KEY exist ONLY in the uncommitted working copy of config/.config/nushell/env.nu (HEAD is clean). Copy them to a safe untracked location (e.g. ~/.config/fish/secrets.fish or a temp file outside the repo) BEFORE any nushell deletion. Final home is defined in M5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Keys exist in an untracked location outside version control
- [ ] #2 env.nu working copy no longer contains plaintext keys (or env.nu is left untouched until M3 with keys backed up)
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Extracted OPENAI/ANTHROPIC/LINEAR keys from env.nu to ~/.config/fish/secrets.fish (chmod 600, outside repo, already sourced by config.fish lines 81-83). env.nu left untouched (nushell still fallback until M3); keys backed up per AC#2. Final layout decided in task-15; NOTE: task-15 must reconcile this real file at ~/.config/fish/secrets.fish with any repo-resident plan to avoid stow conflicts.
<!-- SECTION:NOTES:END -->
