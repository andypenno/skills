---
name: repoify
description: |-
  Trigger on "does this repo obey our conventions?", requests to check agent readiness, or to set up or fix a repo for coding agents. For just the docs use /docs-audit. For a single instruction edit use /agent-authoring.
  Keywords: repoify, standard repo setup, audit repo structure, progressive discovery, living documentation, bootstrap AGENTS.md, map Claude to Codex
---

# Repoify

- **Check or plan** means read-only. Report gaps and proposed fixes. A question never authorises edits.
- **Repoify or set up** means apply the conventions within the requested scope.
- **Fix findings** means address the agreed findings and repeat the same checks.

## Establish the baseline

Identify the target root and inspect local changes, including untracked files. Read existing instructions, including nested and hidden files, before proposing changes. Resolve symlinks and distinguish templates from generated files.

For a Git checkout, run `bash "<skill-dir>/scripts/audit.sh" "<repo-root>"` using the directory containing this SKILL.md. Exit 1 means findings, 2 means incomplete checks. Read the output in either case. For a new folder without Git, check files directly and mark Git checks unverified.

## Apply the same standard in each mode

| Check | When to read |
|---|---|
| [Repository](references/repository.md) | Layout, reproducibility, shared agent entry points and private working files |
| [Documentation](references/documentation.md) | Reader, navigation, accuracy and maintenance |
| [Skills](references/skills.md) | Local workflow coverage, published skills, triggers and bundled resources |

For a whole repo, cover all three. For a narrower request, read only the relevant criteria. Keep equivalent working layouts. Surface conflicting instructions or changes outside scope before acting. Use existing checks and edit the source of generated guidance.

## Verify and report

Trace one real task from a fresh checkout's instructions to the correct area, procedure and proof. After edits, rerun the baseline, inspect the diff and check new files. Run relevant safe tests within scope.

Give each criterion a verdict and evidence. Use `PASS` for verified behaviour, `FAIL` for a demonstrated gap, `NOT APPLICABLE` with a reason, or `UNVERIFIED` with the missing evidence. Group passing checks. For each gap give the path, consequence, smallest fix and recheck. Separate remaining failures from fixes already verified. A passing script alone cannot establish compliance.
