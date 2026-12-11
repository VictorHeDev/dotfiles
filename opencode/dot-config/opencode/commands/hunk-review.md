---
description: Review the current diff in Hunk
---

Load the `hunk-review` skill and follow it for this session.

Focus: $ARGUMENTS

Prefer native STML annotations. If `hunk session context --json` does not list
`stml` in `experimentalFeatures`, tell me to relaunch Hunk with `--experimental`.

Summarize the change in chat and put line-level notes in the Hunk session. Tag
each note with a severity badge: info, warning, or danger.

Do not edit files during review. If something needs to change, write it as a
note and wait for me to say "apply changes".
