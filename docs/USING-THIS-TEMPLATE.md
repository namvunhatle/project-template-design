# Using this template

For design workspaces (PD): screens in Figma, rules in this repo. Nothing builds here, so there is no release workflow and no build step — CI checks the docs. Companion template for code projects: `namvunhatle/project-template`.

**Don't want the terminal?** Paste the prompt in [`SETUP-PROMPT.md`](SETUP-PROMPT.md)
into Claude Code, Codex, or any coding agent and answer its questions — it does
steps 1–4 below with you. The manual steps follow for reference.

1. Create a repository from the template:

   ```bash
   gh repo create MY-PROJECT --template OWNER/project-template-design --public --clone
   cd MY-PROJECT
   ```

2. Replace the placeholders. Start `README.md` from this skeleton (replace
   `FILE_KEY` / `FILE_NAME` and the rule bullets):

   ```markdown
   # PROJECT_NAME

   One line: what this design workspace covers, and who picks the work up (PO / designer / dev).

   **Figma:** [FILE_NAME](https://www.figma.com/design/FILE_KEY/FILE_NAME) — flow: page `...`, [section](https://www.figma.com/design/FILE_KEY/FILE_NAME?node-id=0-1); components: page `Components`, [node](https://www.figma.com/design/FILE_KEY/FILE_NAME?node-id=0-1).

   ## Rules that matter most

   - (Replace with your 3–5 non-negotiables: type sizes, spacing scale, radius, focal points, components as source of truth.)

   Detail: foundations · components · patterns · checklist · figma-workflow (link the files in docs/design-system/).

   ## Working here

   - **PO:** (how to see the flow, where feedback goes, where decisions live)
   - **Designer:** foundations → components → pattern → checklist, then comment the change on the screen. New rule? Component in Figma first, then the doc.
   - **Agents:** AGENTS.md. Open work: HANDOFF.md and GitHub issues.

   New here? docs/GETTING-STARTED.md. Commits and CI rules: CONTRIBUTING.md.
   ```

   - `AGENTS.md`: scope locks, reading list, working rules.
   - `docs/design-system/*.md`: foundations, components, patterns, checklist.
   - `.github/CODEOWNERS`: replace `@OWNER` with your GitHub user or team.
   - `.github/labels.yml`: rename the `area:*` labels to match your screens.
   - `scripts/ci.sh`: trim the required-files list to what your project keeps.
   - Delete this file (`docs/USING-THIS-TEMPLATE.md`) once set up.

3. Push once. Labels sync automatically when `.github/labels.yml` lands on `main`
   (`sync-labels` workflow); issue forms and the PR title check need no setup.

4. Open the first issue and milestone. Use the issue forms; set a `priority:*` label;
   the PR template links issues with `Closes #`. Walk through
   [`GETTING-STARTED.md`](GETTING-STARTED.md) once — it explains the whole
   issue → branch → PR → CI → merge flow for newcomers.

## Notes

- Rulesets / branch protection on a private repository require GitHub Pro (or Team/Enterprise) — this template does not set them up.
- Secret scanning may require GitHub Advanced Security on private repos; `scripts/ci.sh` still scans for common secret shapes on every push/PR.
