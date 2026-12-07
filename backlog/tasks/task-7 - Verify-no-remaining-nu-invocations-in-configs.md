---
id: TASK-7
title: Verify no remaining nu invocations in configs
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T04:00:00Z'
labels: []
milestone: m-2
dependencies: []
ordinal: 7000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Survey said kitty keybinds and helix yazi keybind already use fish -c. Double-check aerospace, television channels, yazi, sketchybar, zk, and any scripts for nu/nushell invocations; convert stragglers to fish (or note for Janet port in M4).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 grep for nu/nushell across configs shows no live invocations
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Converted helix shell to fish (user decision) incl. 3 nu-syntax keybinds (space.N/W, yazi launcher); deleted nu-history tv channel + yazi open_file.nu + commented nu refs in yazi/zk configs. Remaining 'nushell' mentions are historical comments in fish files (accurate documentation of what was replaced) and yazi theme icon name.
<!-- SECTION:NOTES:END -->
