# project-template-design

> Repository template for PD design workspaces: screens live in Figma, this repo holds the rules, decisions and open work. Docs-only — nothing builds here, so CI checks the docs instead of compiling code. Companion for code projects: [`namvunhatle/project-template`](https://github.com/namvunhatle/project-template).

## Use it

**Fastest — let your coding agent do it.** Open Claude Code, Codex, or any
coding agent, paste in the prompt from
[`docs/SETUP-PROMPT.md`](docs/SETUP-PROMPT.md), and answer its questions. It
creates the repo, fills the placeholders with you, runs CI, and opens the first
issue.

Or by hand:

```bash
gh repo create MY-PROJECT --template namvunhatle/project-template-design --public --clone
cd MY-PROJECT
```

Then replace the placeholders (checklist in [`docs/USING-THIS-TEMPLATE.md`](docs/USING-THIS-TEMPLATE.md)), push once, and open the first issue. New to the flow? [`docs/GETTING-STARTED.md`](docs/GETTING-STARTED.md) walks through issues, labels, branches, commits, PRs, CI and merging.

## What's inside

| Path | What |
|---|---|
| [`docs/SETUP-PROMPT.md`](docs/SETUP-PROMPT.md) | Copy-paste prompt that sets up a repo from this template via Claude Code / Codex / any coding agent |
| [`docs/GETTING-STARTED.md`](docs/GETTING-STARTED.md) | Newcomer guide: issue → branch → commit → PR → CI → merge, and what each label means |
| [`docs/design-system/`](docs/design-system/) | Skeleton rule docs: foundations, components, patterns, checklist |
| [`docs/DECISIONS.md`](docs/DECISIONS.md) / [`HANDOFF.md`](docs/HANDOFF.md) | Decisions + PO questions; where work stopped |
| [`docs/figma-workflow.md`](docs/figma-workflow.md) | Editing Figma safely |
| [`AGENTS.md`](AGENTS.md) (+ [`CLAUDE.md`](CLAUDE.md)) | Agent rules skeleton — fill in your scope locks and reading list |
| [`.github/ISSUE_TEMPLATE/`](.github/ISSUE_TEMPLATE/) | Screen-bug / feature / task forms worded for Figma work |
| [`.github/labels.yml`](.github/labels.yml) | Type + `priority:*` + `area:*` labels, synced by workflow |
| [`.github/workflows/`](.github/workflows/) | `ci`, `pr-title`, `sync-labels` — no release workflow, nothing to ship |
| [`scripts/ci.sh`](scripts/ci.sh) | Secret/personal-path scan, broken-link check, required rule docs present |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | Commit/PR/CI conventions (short version of the guide) |

## Workflow at a glance

1. **Issue** — pick a form, write what/where/done-criteria, set type + `priority:*` + `area:*`.
2. **Branch** — one per change (`fix/…`, `docs/…`); design in Figma, run `./scripts/ci.sh` locally.
3. **Commit** — Conventional Commits in English (`type(scope): summary`).
4. **PR** — fill the template (`Closes #…` + how it was verified); `pr-title` check enforces the title.
5. **CI** — `ci` runs `scripts/ci.sh` (secret scan, link check, required docs). Red means do not merge.
6. **Merge** — squash into `main`, delete the branch; the linked issue closes itself.

## Deliberately not included

- No build/release pipeline — there is no artifact to ship; screens live in Figma.
- No ruleset/bootstrap script — branch protection and secret scanning on private repos need GitHub Pro/Advanced Security; `ci.sh` still scans on every push/PR.
- No code templates — for buildable projects use [`project-template`](https://github.com/namvunhatle/project-template) instead.

## License

No license chosen for projects created from this template. Pick one (or keep the repo private) before making it public.
