# PR Body

Write only what a reviewer needs to judge the change, so they grasp it without reading the diff. Start from the purpose; the rest follows from it. Leave out local environment details and promises such as "CI will verify".

A repository template's headings are a guide: add nothing just to fill one, and put no parenthetical notes in headings. Without a template, use only these sections, skipping what reviewers already know:

- `## Summary`: 1–3 sentences: the purpose and the outcome once merged, then why it is needed now. Link the issue.
- `## Evidence`: before and after, above the level of the diff. Never copy diff lines or list changes by file.
  - Behavior: each acceptance criterion of the requested change met by running the real artifact, not by claims: screenshots for UI; otherwise output or a test that fails before and passes after, pasted verbatim. Never omit for a behavior change.
  - Structure: file or call trees in `diff` or `text` blocks, tables, pseudocode, Mermaid diagrams, or SVGs (e.g. from D2). Omit when the diff reads at a glance.
  - Draw from `git diff` and the code, not memory, and check the rendered result, on the PR page if not locally.
  - Move evidence too large for the body, such as long test output, many before/after images, or HTML visual diffs and perf reports, into a PR artifact. Keep its gist in the body with a one-line link to the artifact. Readers without the artifacts preview never see the tab, and signed-out ones following the link land on the PR page, so the body must let them judge the change on its own.
- `## Reviewer focus` (optional): what only a human can check, each as an action and its expected result, e.g. "Open X with Y → Z is shown". Omit when the evidence already settles everything.
- `## Impact` (optional): one-way or two-way door, blast radius, and up to 3 things reviewers must know. Omit unchanged behavior and changes not made.
