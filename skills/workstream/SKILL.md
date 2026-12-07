---
name: workstream
description: |-
  Trigger when the user asks to use workstream, or substantial work needs retained intermediate files, explicit task boundaries, parallel task results or resumption from files instead of chat history. Also when the user wants to inspect the working behind a multi-step investigation or comparison. Do NOT trigger for a quick answer, an ordinary small edit or only a fresh-session prompt (use /handoff); for a contract carried to another system use /agent-brief.
  Keywords: workstream, keep the working, intermediate files, task folders, RESULT.md, resumable work, file-based workflow
---

# Workstream

Organise work so a fresh agent can find the objective, continue an eligible task and inspect the evidence without the original conversation. Use the smallest useful workspace. This is a file contract, not an agent runtime.

## Establish scope and location

Invocation does not expand authority. A plan-only request permits a plan, not execution. Read-only work remains read-only; creating local working files does not authorise changes to the system being investigated.

Before creating a workspace, read the applicable repository instructions, inspect Git status and identify authoritative inputs. Resolve material gaps in the objective, permitted actions or required checks.

**Runtime workspace** means the generated task structure and its working artifacts, not the requested source-code or documentation deliverable. Do not commit or publish the workspace unless the user explicitly asks for those artifacts to be committed or published. Permission to commit a deliverable is not permission to commit its working notes.

1. In a repository, use an explicitly supplied workspace location; otherwise propose `docs/plans/<workstream-name>/`.
2. Verify the actual proposed path is ignored with `git check-ignore -q -- <path>` and inspect its matching rule with `git check-ignore -v -- <path>`. A verbose match can be a `!` exception, so its exit status alone is not proof. Inspect tracked content with `git ls-files -- <path>`; an ignore rule does not untrack files. Check symlinks and the resolved location, not just the spelling of a parent directory.
3. Use an ignored, untracked location without another question. If it is not ignored, contains tracked material or resolves outside the expected location, explain the consequence and confirm where to put the workspace before creating it. Outside a repository, confirm a location unless the user already supplied one.
4. Do not silently add ignore rules, choose another directory or overwrite an earlier workspace. Use a distinct name for new work. Resume an existing workspace only when that is the intended task.
5. After creation, check the actual generated paths against ignore rules and Git status. Before any authorised commit, inspect the complete staged path list and diff. Exclude runtime artifacts unless their inclusion was explicitly requested; never force-add them as routine follow-through.

For an explicitly requested committed workspace, first confirm its location and publication scope, then apply the exception only to those named artifacts. Do not retain credentials or unnecessary personal data even in an ignored directory. Ignored does not mean access-controlled.

## Establish the file contracts

Find the installed skill directory from the harness-provided base path or by locating this skill's `SKILL.md`. Resolve the linked files below relative to that directory; never hardcode a plugin cache, home directory or this checkout.

- Use [templates/AGENTS.md](templates/AGENTS.md) for the workspace's small routing file. It belongs inside the workspace, not at the repository root. Keep existing project instructions intact and follow their precedence.
- Use [templates/CONTEXT.md](templates/CONTEXT.md) inside each task folder to define its contract.
- Use [templates/RESULT.md](templates/RESULT.md) for the required task result. This template owns the result's contents.
- Read [references/workspace-patterns.md](references/workspace-patterns.md) when choosing between sequential stages, parallel tasks, collections or linked notes.

Replace placeholders with actual paths and decisions. Omit unused scaffolding; do not create empty shared directories, scripts or configuration. Keep each instruction in one place and link to it from task contracts.

The root routing file records the objective, permitted scope, authoritative input locations, task ownership and dependency map. Include resolved, worker-accessible links to this skill's instructions and result template, and require workers to read them before attempting a task. Keep current task status there, with one writer. Point to contracts and results rather than repeating their contents. Identify the final result path before starting.

Define tasks by independently checkable outcomes, not agent identities. Each has its own folder and `CONTEXT.md`. Apply the stage-numbering convention in the workspace patterns reference so folder names show parallel work and dependent stages. Each task contract must identify the input version it uses, its allowed writes, its checks and what makes it stop.

## Execute and retain the working

1. Read the root routing file, assigned task contract, relevant shared guidance and required upstream results. Load supporting artifacts when needed to check a claim. Do not load the entire workspace by default.
2. Verify required inputs exist and prerequisite results satisfy this task's input contract. A calculation needs successful upstream checks; a reporting or synthesis task may accept a truthful blocked or failed result while withholding conclusions that require success. An existing `RESULT.md` or status label is not proof. If required evidence is missing or a dependency is unresolved, stop that task rather than manufacture an answer.
3. Preserve source inputs and distinguish them from derived artifacts. Record sources, transformations, consequential decisions and reproducible commands where relevant. Keep intermediate files that explain or substantiate the result, not an indiscriminate dump of private data or tool output.
4. Run the task's checks against the actual outputs. Use status values `pending`, `running`, `complete`, `blocked` and `failed`. Mark complete only after the contract is satisfied; record observed checks separately from unverified work.
5. End every attempted task with `RESULT.md`, following its template, including blocked and failed attempts. A pending task does not need a fictional result. If a worker is interrupted before writing one, its parent records the interruption and missing evidence without inventing the worker's findings.
6. Before starting a dependent task, read the upstream result and verify the evidence needed for that handover. Do not treat the summary as a substitute for authoritative artifacts when the decision depends on their detail.

A synthesis is a task too, with its own contract and result. Link the final result from the routing file. For a single-task workspace, that link can point directly to the task's result; do not create a redundant summary layer.

## Fan out without sharing writes

Use the available runtime to launch and supervise workers, bound concurrency and handle completion or retries. Folder structure does not enforce isolation or schedule execution. Follow `/agent-authoring` for spawn-prompt mechanics.

- The parent owns the task map, root status and synthesis. Supply each worker with its workspace entry point, assigned contract and output location.
- Workers keep workspace writes inside their assigned task folders. Project-deliverable writes require locations and permissions explicitly named in the task contract. Shared guidance and common input snapshots remain read-only during the run.
- Separate task folders do not isolate concurrent edits to project code. Such work needs the worktree isolation required by `/agent-authoring`, with evidence paths the parent can actually access.
- Start a task only when its dependencies satisfy its input contract. Independent tasks may run together. Do not dispatch a retry or replacement while an earlier worker can still write the same folder.
- Before synthesis, enumerate expected tasks and read back their results, artifacts and checks. Resolve missing or conflicting findings, or state precisely which conclusions remain partial. Do not concatenate reports and call it reconciliation.

## Resume, retry and finish

On resumption, read the files and actual system state before trusting root status. Reconcile what completed, what was interrupted and which checks still need running. A replacement worker takes over a task, not a permanent agent folder.

Preserve earlier results and evidence when retrying, using distinguishable attempt paths. Record why the earlier attempt was superseded and which attempt is current. If inputs, task instructions or upstream outputs change, mark affected downstream conclusions stale in the routing file and require rechecking before use. Preserve their old results as evidence, not as current truth.

Before reporting completion, reconcile the task map against actual folders. Every attempted task must have a truthful result and accessible supporting artifacts. Check the final result against the original objective and scope. Report unresolved tasks and unrun checks alongside the outcome. Return the final result's location; retain the workspace unless removal is explicitly requested.
