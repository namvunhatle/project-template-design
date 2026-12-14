# PROJECT_NAME · Agent rules

Replace this file with your project rules. Keep it short: scope locks, what to
read before designing, working rules, and the git convention.

## Scope

- (What is locked, e.g. concept/flow by the PO, and what a session may fix: UI bugs, states, edge cases, motion.)
- Platform notes (touch targets, system fonts, navigation patterns).

## Read before designing

Only when starting to design or edit Figma, not every session.

1. `docs/design-system/foundations.md` and `docs/design-system/checklist.md`
2. `docs/DECISIONS.md`: don't reopen decided items
3. `docs/figma-workflow.md` before writing to Figma

## Working rules

- Components first, then screens. Run the checklist on screenshots before calling anything done.
- When a fix changes a rule, update `docs/design-system/` in the same session.
- Keep replies to the user very short.

## Git

Conventional Commits (`feat`, `fix`, `docs`, `style`, `refactor`, `chore`, optional scope). Everything committed is in English.
