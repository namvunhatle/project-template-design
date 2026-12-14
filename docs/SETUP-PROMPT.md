# Setup prompt

Copy the block below into Claude Code, Codex, or any coding agent. It asks a
few questions, creates the repo from this template (private by default), fills
in the placeholders with you, runs CI, pushes, and opens the first issue.
No terminal needed.

```text
Set up a new PD design-workspace repo from the template for me.

Template: https://github.com/namvunhatle/project-template-design
Follow in that repo: docs/USING-THIS-TEMPLATE.md, then docs/GETTING-STARTED.md.

Ask me first, one at a time, and wait for each answer:
1. Project name (repo name, lowercase with hyphens) + one-line description.
2. Figma file link (+ flow section / Components links if I have them).
3. My GitHub username (for CODEOWNERS).
4. Which screens/flows should the area:* labels cover? Suggest a starter set.
5. What is locked by the PO, and what may a session change?
6. Private or public? Default private.

Then create the repo from the template, clone it, replace every placeholder
per docs/USING-THIS-TEMPLATE.md (README skeleton, AGENTS.md, docs/design-system/,
CODEOWNERS, area:* labels, trim scripts/ci.sh required-files), run
./scripts/ci.sh until green, commit (Conventional Commits), push, and open the
first Task-form issue with the full remaining progress + priority/area labels.
Show me the repo and issue URLs, then explain next steps from
docs/GETTING-STARTED.md in plain words.

Never invent Figma links, screen names, or decisions — leave a TODO and ask.
```
