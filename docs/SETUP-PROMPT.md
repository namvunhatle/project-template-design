# Setup prompt — hand this to your coding agent

No terminal needed. Open your coding agent (Claude Code, Codex, or any other
agent that can read files and run commands), paste the prompt below, and answer
its questions. It creates the repo from this template, fills in the placeholders
with you, and pushes the first version.

## The prompt (copy everything in the block)

```text
Set up a new PD design-workspace repo from the template for me.

Template: https://github.com/namvunhatle/project-template-design
Docs to follow: docs/USING-THIS-TEMPLATE.md and docs/GETTING-STARTED.md in that repo.

Ask me these questions first, one at a time, and wait for my answers:
1. Project name (repo name, lowercase with hyphens) and one-line description.
2. Figma file link, and the flow section + Components page node links if I have them.
3. My GitHub username (for CODEOWNERS).
4. Which screens/flows should the area:* labels cover? Suggest a starter set from my answers.
5. What is locked by the PO (concept/flow) and what may a session change?
6. Private or public repo? Default to private unless I say public.

Then:
- Create the repo from the template with gh (private by default).
- Clone it, replace every placeholder per docs/USING-THIS-TEMPLATE.md:
  README.md (from the skeleton there), AGENTS.md, docs/design-system/*.md,
  .github/CODEOWNERS, .github/labels.yml (area:* renamed to my screens),
  and trim scripts/ci.sh's required-files list to what I keep.
- Run ./scripts/ci.sh until it passes.
- Commit with a Conventional Commit, push, and open the first issue from the
  Task form (include the full remaining progress), with priority and area labels.
- Show me the repo URL and the first issue URL, then briefly explain what to do
  next from docs/GETTING-STARTED.md (in plain words, no jargon).

Do not invent Figma links, screen names, or decisions — if I am unsure, leave a
clear TODO and tell me what to decide.
```

## What to have ready

- A GitHub account and `gh` signed in (the agent can check with `gh auth status` and tell you if not).
- Your Figma file link (and ideally the flow section link).
- One sentence about what the product/flow is.

## No agent handy?

Follow [`USING-THIS-TEMPLATE.md`](USING-THIS-TEMPLATE.md) by hand — it is the
same steps the prompt asks the agent to do.
