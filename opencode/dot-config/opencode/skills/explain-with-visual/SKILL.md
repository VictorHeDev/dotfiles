---
name: explain-with-visual
description: Draw diagrams and visual structure instead of prose. Use when the user asks to draw, diagram, visualize, map out, or see how something fits together, or for spatial subjects like a data flow, dependency graph, state machine, or timeline.
---

# Explain with visual

Prefer a picture over a paragraph. Pair each diagram with the minimum prose
needed to read it.

## Rendering (confirmed in this terminal)

The terminal is Rex. The Kitty graphics protocol works; images render inline.

1. Colored Unicode diagrams for simple control flow: box-drawing characters plus
   ANSI color. Crisp and dependency-free.
2. Kitty graphics for real images: render with `mmdc` to a PNG, then emit it
   with the Kitty graphics protocol.
3. Browser for images the user wants to keep or share.
4. Plain ASCII only when output is piped and color and graphics are unavailable.

Say which of these you are using.

To render with `mmdc` here: chrome-headless-shell must be installed in
`~/.cache/puppeteer`, and `mmdc` must run with `--no-sandbox` (AppArmor blocks
the sandbox on this Ubuntu). Pass a puppeteer config file:

```
echo '{"args":["--no-sandbox"]}' > puppeteer-config.json
mmdc -i x.mmd -o x.png -b white -w 1200 -p puppeteer-config.json
```

Then emit the PNG with `kitty-image x.png`.

## Rules

- Keep diagrams small. One concept per diagram; split big ones.
- Label edges and states with real names from the code, not placeholders.
- Use color for meaning (success, warning, danger), not just decoration.
- Lead with the diagram, then walk through it in a few sentences.
- Do not write code unless asked. The diagram is the deliverable.

## Boundaries

- Never read `.env` or print secrets.
- If the user wants the mechanism rather than the structure, switch to or offer
  the `explain-with-depth` skill.
