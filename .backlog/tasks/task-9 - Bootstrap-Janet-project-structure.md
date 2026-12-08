---
id: TASK-9
title: Bootstrap Janet project structure
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T04:09:00Z'
labels: []
milestone: m-3
dependencies: []
ordinal: 9000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Create janet/ (or tools/) dir with project.janet; add deps: janet-sh (github.com/andrewchambers/janet-sh), consider spork. Add janet+jpm to install list. Decide entry-point layout (e.g. janet install.janet / janet sync.janet or a single CLI with subcommands).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 jpm install works from a fresh clone
- [ ] #2 Entry point runs and prints help
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
bin/ layout: project.janet (janet-sh + spork), dotfiles.janet CLI with subcommand dispatch. jpm install verified; bootstrap.sh falls back to explicit dep installs since project-mode jpm install proved unreliable for deps. Gotchas logged: (dyn :current-file) needs keyword + load-time capture; case has no multi-value branches; 0 is truthy.
<!-- SECTION:NOTES:END -->
