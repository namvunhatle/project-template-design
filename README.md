# project-template-design

A GitHub template for PD design workspaces: screens live in Figma, this repo holds the rules, decisions and open work. Nothing builds here, so CI checks the docs. For code projects use [`project-template`](https://github.com/namvunhatle/project-template) instead.

## Install

Copy this one line into Claude Code, Codex, or any coding agent:

```text
Set up a new PD design-workspace repo from https://github.com/namvunhatle/project-template-design — read its docs/USING-THIS-TEMPLATE.md and docs/GETTING-STARTED.md, ask me what you need, then do it (private by default).
```

The agent reads the template docs itself, asks a few questions, creates the repo, and opens the first issue.

## Use

1. **Log it as an issue.** Pick a form (screen bug / feature / task), fill in what, where (Figma link) and how you'll know it's done. Set priority + area labels.
2. **Design on a branch.** One branch per change. Foundations → components → pattern → checklist on a screenshot.
3. **Open a PR.** Conventional Commit title, `Closes #…`, how it was verified. `ci` and `pr-title` checks run automatically.
4. **Merge.** Squash into `main` when green; the issue closes itself.

New to the flow? [`docs/GETTING-STARTED.md`](docs/GETTING-STARTED.md) explains every step, label and check. Manual setup: [`docs/USING-THIS-TEMPLATE.md`](docs/USING-THIS-TEMPLATE.md).

## What's inside

- `docs/design-system/`: skeleton rule docs (foundations, components, patterns, checklist)
- `docs/DECISIONS.md`, `docs/HANDOFF.md`: decisions + PO questions; where work stopped
- `docs/figma-workflow.md`: editing Figma safely
- `AGENTS.md`: agent rules skeleton (your scope locks and reading list)
- `.github/ISSUE_TEMPLATE/`: screen-bug / feature / task forms worded for Figma work
- `.github/labels.yml`: type + `priority:*` + `area:*` labels, synced by workflow
- `.github/workflows/`: `ci`, `pr-title`, `sync-labels` — no release workflow, nothing to ship
- `scripts/ci.sh`: secret/personal-path scan, broken-link check, required docs present
- `CONTRIBUTING.md`: commit/PR/CI conventions

## Not included

No build or release pipeline (screens live in Figma), no ruleset bootstrap (branch protection on private repos needs GitHub Pro; `ci.sh` still scans every push/PR).

## License

MIT. See [LICENSE](LICENSE). Repos created from this template inherit it — change it if your project needs different terms.
