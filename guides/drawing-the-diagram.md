# Drawing the threat-model diagram

Start from `system/architecture.svg` (or the Mermaid source `system/architecture.mmd`) and make it yours.

## Steps

1. **Check the elements**: every external entity, process, data store and data flow from `portal-overview.md` is on the
   diagram. Add anything you find in the config files that is missing.
2. **Draw the trust boundaries**: dashed boxes or lines where the level of trust changes. Ask: "What is on each side,
   and who controls it?" Typical boundaries separate the internet from your server, your server from third-party
   services, public areas from admin areas, an application from the database it uses, and the management path (SSH,
   Docker) from everything else.
3. **Number the boundaries** (TB1, TB2, ...) and keep the flow numbers (F1, F2, ...). Your risk register refers to them.
4. **Mark entry points**: where outsiders can send data in. Each entry point crosses at least one boundary.
5. **Add a legend** and a date, and say "as built on 30 Nov 2026".

## Free tools

| Tool | Good for | Notes |
|---|---|---|
| diagrams.net (draw.io) | Freehand diagrams | Free, works in the browser or offline; save the `.drawio` file too |
| Mermaid | Diagrams as text | Paste `architecture.mmd` into mermaid.live; GitHub shows Mermaid in Markdown files |
| OWASP Threat Dragon | Threat models with STRIDE built in | Free and open source; exports JSON and PDF |
| Excalidraw | Quick sketches | Free in the browser |

## Hand in

- The diagram as PNG or SVG, readable at 100% zoom.
- The source file (`.drawio`, `.mmd` or Threat Dragon JSON) so someone can update it later.
