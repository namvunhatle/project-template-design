# Using this template

For design workspaces (PD): screens in Figma, rules in this repo. Nothing builds here, so there is no release workflow and no build step — CI checks the docs. Companion template for code projects: `namvunhatle/project-template`.

1. Create a repository from the template:

   ```bash
   gh repo create MY-PROJECT --template OWNER/project-template-design --public --clone
   cd MY-PROJECT
   ```

2. Replace the placeholders:

   - `README.md`: project name, Figma links, your core rules.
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
