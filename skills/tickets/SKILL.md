---
name: tickets
description: |-
  Trigger whenever writing to an issue-tracker ticket: creating one, filing a bug, splitting work into sub-tasks, updating or rewriting a description, commenting, or drafting a ticket for someone else to create. Also when an investigation, plan or bug report should become a ticket. Loads alongside an organisation's own ticket skill: that one owns the project, fields, prefixes and people, this one owns how the ticket reads. Do NOT trigger for MR or PR descriptions or commit messages.
  Keywords: ticket, create a ticket, raise a ticket, file a bug, new task, sub-task, story, epic, issue, Jira, acli, update the ticket, ticket description, rewrite the ticket, comment on the ticket, definition of done, acceptance criteria, done when
---

# Tickets

A ticket briefs a coding agent on a change: why it is needed, where in the system it sits, how it will be done, and what a finished change looks like. A human must still be able to read it in a minute, so it carries exact names and checks, and nothing the reader does not need.

## Shape

Use these sections in this order, as headings at one level. Drop a section with nothing to say rather than padding it, and size the whole ticket to the change.

| Section | Answers | Holds |
|---|---|---|
| Problem | Why | The observable behaviour and what it costs: what fails, where (environment, tool, endpoint), the exact error text, how widespread. For new work, the gap the change closes. |
| Repro | Defects only | Environment, identifiers, the exact request or steps, and the actual output in a code block. |
| Cause | Where | The trace from symptom to code: files, symbols and the chain between them. Mark anything inferred rather than read. For new work with no defect, title it Context: where the change lands and what is there now. |
| Fix | How | The approach, each decision with its reason, and where the change lives. Not a diff. Say what stays unchanged when a reader would ask. |
| Done when | What finished looks like | Pass/fail checks an agent can run locally. See below. |

Two optional sections, only when they carry something: **Out of scope** for work a reasonable reader would otherwise do, and **Open questions**, listed rather than buried in prose.

The same names fit every kind of ticket. A small chore keeps Problem, Fix and Done when, a line or two each. A parent story or epic puts its goal in Problem, its sub-tasks in Fix, and the outcome of the whole in Done when; the detail lives in the sub-tasks.

## Done when

- **Local only.** Each item is something an agent can run and observe on its own machine: the build, named tests, a schema or contract check, an `rg` sweep that must come back empty. A check that needs a deployed environment goes on a separate "After deploy" line outside Done when, because the agent cannot finish the ticket against it.
- **Fails when the change is wrong.** Prefer one test that catches a regression in every caller over one test per case.
- **Behaviour, not steps.** "A null element returns `invalid_input` naming `schematics[0]`", not "add a null check".

## Title

Imperative, naming the behaviour after the change: "Reject null array elements as invalid_input instead of internal_error". Not the symptom and not the code edit. An organisation's prefix comes from its own skill or the repo's instructions.

## Failures to avoid

- An Expected section beside Done when, or any section that restates another.
- Labelled paragraphs ("Cause: ... Fix: ...") in place of headings.
- Pasted prompts, transcripts or chat logs, and session narration ("as discussed").
- Secrets, tokens or personal data in a repro.
- A second create after an error without first checking the first one did not land.

## Updating a ticket

- Change only what was asked. Rewriting an existing ticket into this shape is a request, never a default.
- Keep embedded media and links intact.
- Read the ticket back after writing and check the fields and sections landed.

## Tracker specifics

| Tracker | Mechanics |
|---|---|
| Jira | `jira.md` next to this file |
| GitHub, GitLab issues | Markdown: the sections are `###` headings in the body as written |

When the harness names this skill's base directory, read `<base>/jira.md`. Otherwise locate it rather than hardcoding a path, newest copy first:

```bash
fd -H -L -t f -p 'tickets/jira\.md$' ~/.claude/plugins ~/.claude/skills ~/.agents/skills -X ls -t | head -1
```
