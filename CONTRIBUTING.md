# Contributing

This repo is a design workspace: screens live in Figma, and this repo holds the
rules (`docs/design-system/`) that keep them consistent. Agent rules live in
[`AGENTS.md`](AGENTS.md); this file only covers how changes land on GitHub.

## Commits and pull requests

[Conventional Commits](https://www.conventionalcommits.org/):
`type(scope): imperative summary`, in English.

- Types: `feat`, `fix`, `docs`, `style`, `ci`, `build`, `chore`, `refactor`, `perf`, `test`
- Subject: imperative mood, no trailing period, at most 72 characters
- PR title must follow the same convention; the `pr-title` workflow checks every PR

One branch per change. Fill the PR template: summary, linked issue, and how the
change was verified (CI run URL, checklist result on a screenshot, or manual test).

## CI

Docs-only: nothing here compiles, so [`scripts/ci.sh`](scripts/ci.sh) checks the
repo itself — leaked secrets or personal paths, broken relative links, and the
rule docs `AGENTS.md` requires. It runs on every push to `main` and every pull
request (`.github/workflows/ci.yml`). Keep it green; never commit secrets,
personal information, or third-party proprietary assets.

## Issues, labels and milestones

Every bug, feature and planned task gets an issue so the work survives the chat
session: use the [issue forms](.github/ISSUE_TEMPLATE/), state the full remaining
progress, and set a `priority:*` label. Labels are defined in
[`.github/labels.yml`](.github/labels.yml) (type + priority + `area:*` per screen)
and synced to the repo by `sync-labels` whenever that file changes on `main`.
Group issues under a milestone (e.g. `v1.0`) when they share a goal.

Decided items stay in [`docs/DECISIONS.md`](docs/DECISIONS.md) and open work in
[`docs/HANDOFF.md`](docs/HANDOFF.md) — issues link to them, they do not replace them.
