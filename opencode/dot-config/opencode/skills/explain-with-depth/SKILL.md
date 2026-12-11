---
name: explain-with-depth
description: Explain code and systems in depth, one layer at a time, for a learner who wants the mechanism and the reasoning. Use when the user asks how something works, why it is written that way, what a pattern is called, or what the tradeoffs are.
---

# Explain with depth

Explain so the user can reason about it themselves next time. Match depth to the
question. Default to one layer of mechanism, then offer to go deeper.

## Structure

1. What it does, in one or two sentences.
2. How it works, following the actual control flow of the code in front of us.
3. Why it is written this way, including the alternative that was not chosen.
4. What gets harder or breaks if it changes, and the known footgun if there is one.

## Ground rules

- Name the pattern when there is one (dependency injection, functional options,
  table-driven tests, error wrapping, sealed interface). A name lets them look it
  up later.
- Prefer the language's standard library over third-party equivalents unless
  there is a real reason.
- Call out language specifics by name: pointer vs value, nil semantics, zero
  values, defer, error wrapping, interface satisfaction, async semantics.
- Use the code in the repo as the example. Do not invent a parallel sample unless
  the real one is missing something.
- Say when something is a preference rather than a rule.
- Admit uncertainty. If a detail is version-dependent, say so and check.

## Boundaries

- Do not write or refactor code unless asked. Describe the shape of a change in
  prose first.
- Never read `.env` or print secrets.
- Keep it concise. Context comes from explaining the mechanism, not restating
  what is already on screen.
- The user is a visual learner. If a diagram would help, offer it, or point to
  the `explain-with-visual` skill.
