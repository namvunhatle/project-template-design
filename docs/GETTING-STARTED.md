# Getting started

For anyone new to this repo — PO, designer, dev, or AI session. It explains how a
piece of work travels from an idea to `main`, and what each moving part means.
Setup steps (placeholders to replace) live in
[`USING-THIS-TEMPLATE.md`](USING-THIS-TEMPLATE.md); commit and CI rules are in
[`CONTRIBUTING.md`](../CONTRIBUTING.md); design rules in
[`AGENTS.md`](../AGENTS.md).

## The big picture

Screens live in Figma. This repo holds the rules that keep them consistent
(`docs/design-system/`), the decisions already made (`docs/DECISIONS.md`), where
work stopped (`docs/HANDOFF.md`), and — via GitHub Issues — what still needs doing.

Nothing here compiles. There is no build or release step; CI checks the repo
itself (see [CI](#ci-what-gets-checked-and-why)).

## 1. Create the repo (once per project)

```bash
gh repo create MY-PROJECT --template namvunhatle/project-template-design --public --clone
cd MY-PROJECT
```

Then replace the placeholders listed in
[`USING-THIS-TEMPLATE.md`](USING-THIS-TEMPLATE.md) and push. Labels sync
automatically from `.github/labels.yml` the first time it lands on `main`.

## 2. Log the work as an issue

Every bug, feature and planned task is an issue, so the plan survives the chat
session. Use the **New issue** button and pick a form:

| Form | Use it for | Title starts with |
|---|---|---|
| **Screen bug** | A frame breaks a rule, or looks wrong against the design system | `[bug] ` |
| **Feature request** | A new capability (needs PO confirmation if it changes screens) | `[feature] ` |
| **Task** | Planned design/docs work — include the *full remaining progress* | `[task] ` |

Fill every required field: what and why, where it is (Figma frame link), and
**how we will know it is done** (measurable criteria + the evidence to attach:
checklist result on a screenshot, CI run, diff).

### Labels — what they mean

- **Type** (one per issue, comes from the form): `bug`, `enhancement`,
  `documentation`, `chore`.
- **Priority** (set it yourself): `priority:high` — blocked path / handoff,
  `priority:medium` — plan next, `priority:low` — later, needs detail or PO input.
- **Area** (`area:*`): which screen or surface — rename these to your product
  (e.g. `area:onboarding`, `area:preview`, `area:design-system`).
- **Other**: `blocked` (waiting on something else), `accessibility`,
  `performance`, `good first issue`, `help wanted`.

Group related issues under a **milestone** (`v1.0`, `2026-Q3`, …) when they share
a goal. Questions for the PO that are not yet tasks stay in
[`DECISIONS.md`](DECISIONS.md) under "Questions for PO" — they become issues once
answered.

## 3. Do the work on a branch

One branch per change, named by type: `feat/…`, `fix/…`, `docs/…`, `chore/…`.

```bash
git checkout -b fix/button-spacing
# design in Figma, update docs/design-system/ in the same session if a rule changed
./scripts/ci.sh   # run locally before committing
```

The designer flow for a screen: foundations → components → pattern → checklist
on a screenshot → comment the change on the Figma screen.

## 4. Commit

[Conventional Commits](https://www.conventionalcommits.org/), in English:
`type(scope): imperative summary` — e.g. `fix(preview): card gap 12 → 16`.
Types: `feat`, `fix`, `docs`, `style`, `ci`, `build`, `chore`, `refactor`,
`perf`, `test`. Body (optional) explains *why*, wrapped at 72 columns.

Never commit secrets, personal paths (`/Users/<name>/…`), or third-party
proprietary assets — CI rejects them anyway.

## 5. Open a pull request

Push the branch and open a PR against `main`. Fill the PR template:

- **Summary** — what changed and why (link Figma frames).
- **Linked issue** — `Closes #123` (auto-closes the issue on merge).
- **How it was verified** — CI URL, checklist result, or manual test. "It looks
  fine" is not verification.
- **Checklist** — title follows Conventional Commits, no secrets/PII, docs updated.

PR title must follow Conventional Commits too; the `pr-title` check enforces it.

## 6. CI — what gets checked and why

Two checks run on every PR (and on every push to `main`):

| Check | Workflow | What it does |
|---|---|---|
| `pr-title` | `.github/workflows/pr-title.yml` | PR title matches Conventional Commits |
| `ci` | `.github/workflows/ci.yml` → `scripts/ci.sh` | Secret/personal-path scan, broken relative markdown links, required rule docs still present |

If `ci` fails, read the log, fix locally (`./scripts/ci.sh` runs the same checks),
and push again — the check re-runs automatically. A red CI means "do not merge",
not "merge anyway".

## 7. Merge

When checks are green and the change is verified: **squash-merge** into `main`
and delete the branch. The PR title becomes the commit on `main`, so keep it
meaningful. The linked issue (`Closes #123`) closes itself.

After merging, pull `main` locally before starting the next branch:

```bash
git checkout main && git pull
```

## Where things live

| Path | What |
|---|---|
| `docs/design-system/` | Foundations, components, patterns, checklist |
| `docs/DECISIONS.md` | Decisions made + questions for the PO |
| `docs/HANDOFF.md` | Where work stopped, open items |
| `docs/figma-workflow.md` | Editing Figma safely (bridge, tokens, comments) |
| `AGENTS.md` | Rules for AI sessions (read first) |
| `CONTRIBUTING.md` | Commits, PRs, CI, labels — the short version of this file |
| `scripts/ci.sh` | The checks CI runs |
