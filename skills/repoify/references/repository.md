# Repository checks

## Ownership and reproducibility

Trace a normal change through first-party source, configuration, dependencies, tests and CI. Check that new work has an obvious home, shared behaviour has one owner and generated files have an identifiable source. Flag misplaced files or mixed responsibilities with an example. Exclude vendor trees, build output and submodules from first-party rules.

Could a fresh agent reproduce the build and verify the result without this machine, its caches or sibling checkouts? Check prerequisites, submodule setup, scripts and test commands against what the repo ships. Inspect the actual output when correctness depends on it. Reuse structural tests where available. Don't introduce CI, release policies or a new framework as part of setup.

## Agent entry points

Use root `AGENTS.md` for shared guidance. Keep area-specific exceptions near the code. Always put Claude's entry point at `.claude/CLAUDE.md` with exactly one line, `@../AGENTS.md`. Never leave a root `CLAUDE.md`. Reconcile any unique instructions before replacing an existing file.

When local skills exist, prefer `.agents/skills/` with `.claude/skills` linked to `../.agents/skills`. Link the directory so new skills appear automatically. Preserve a working reverse link. Never replace a real directory with a link without reconciling its contents. Check what Git actually tracks, including link targets.

## Local work

Create `docs/plans/` locally during setup. Use `/docs/plans/` in the root `.gitignore` unless an existing repo rule covers it. An empty ignored directory won't survive a clone. Don't require a placeholder.

Tell agents in `AGENTS.md` to keep plans, working PRDs, TODOs and temporary handoffs there. Update progress so another session can resume. Move lasting decisions into the owning guide. Tracked docs must work without private plans.

Track tests and reproducible setup scripts. Keep coverage and generated results in ignored directories outside `docs/`. Exclude credentials, private configuration and machine-specific evidence. Report paths without exposing values. Flag tracked exceptions before moving or untracking anything.
