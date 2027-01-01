# Documentation checks

| Entry point | Reader and purpose |
|---|---|
| Root `README.md` | Users need the problem solved, requirements, installation, configuration and use. Link to contributor guidance when relevant. Keep agent rules, build internals and test procedures elsewhere. |
| Root `AGENTS.md` | Give agents project constraints, changes that must stay in sync, how to verify them and when to load each guide or skill. Route through `docs/README.md` and the nearest folder README. Leave personal preferences in personal instructions. |
| `docs/README.md` | Match tasks to links so a reader can follow one route without loading every guide. |
| Major first-party folder READMEs | Explain purpose, ownership, local conventions and where additions belong. Skip file inventories. Link to deeper guidance where useful. |
| Guides under `docs/` | Keep durable details on architecture, dependencies, builds, testing and troubleshooting. Use `docs/contributor.md` for contributor setup if there is no equivalent. |

Check links and commands against the checkout. Compare claims to source, manifests and tests. Look for stale examples, unreachable guides, duplicated rules and contradictions between parent and child instructions. A directory needs a README when it owns meaningful conventions, not just because it exists.

Make maintenance explicit in `AGENTS.md`. When behaviour changes, a correction exposes a gap or a failure teaches a reusable lesson, update the affected instructions, READMEs, guides and skills in the same change. Replace stale advice with the constraint, failure mode and proven check. Keep each fact in one place.
