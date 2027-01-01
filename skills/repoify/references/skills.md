# Skill checks

## Coverage

Map recurring specialist tasks to their current owner. Look for procedures agents repeatedly reconstruct, overlapping triggers and broad skills that combine independent jobs. Extend a matching skill first. Split distinct workflows and invoke shared skills by name. An empty directory proves nothing. Don't invent skills for ordinary commands.

Distinguish skills used to work on the repo from skills it distributes. Keep published skills in the package's discovery path. Check catalogues, callers and installation instructions against actual names. Verify a fresh checkout can resolve each dependency.

## Structure

Use /agent-authoring for agent-facing prose. Record the local authoring rules in `AGENTS.md` or link to their existing home.

- Use `<name>/SKILL.md` with matching lowercase kebab-case name and valid YAML. Write a brief `description: |-` that says when to trigger, gives nearby exclusions and ends with `Keywords:` followed by comma-separated alternate phrases. Test a natural request and a near miss against neighbouring descriptions.
- Keep the body focused on decisions, steps, failure handling and proof. A pointer alone leaves the task unspecified. Move conditional detail out of the main path.
- Put detailed procedures and examples in `references/`, repeatable executable logic in `scripts/` and reusable starting files in `templates/`. Create only what the task needs. Explain when to load or run each resource. Resolve paths from the installed skill directory.
- Keep required teaching material inside the bundle. Point to another skill by name for a shared workflow. Project files the task actually reads or changes are inputs, not a substitute for bundled instructions.

Check each link, script and template, including case and tracking. Keep general skills such as repoify in the agent installation. Define project-specific skills locally. Only share a project skill from another repository when that repository is a pinned submodule. Link only the required skill directories into `.agents/skills/` with relative symlinks. Verify the Git submodule entry and targets after initialisation. Keep personal hardware and connection details out of tracked skills. Inspect scripts before running safe self-checks. Never run an unfamiliar project's scripts merely to audit it.

The bundled audit checks common skill locations and uses Python 3 with PyYAML when available. Inspect custom paths, ignored definitions, references in prose and actual harness discovery separately. Missing tooling leaves checks unverified.
