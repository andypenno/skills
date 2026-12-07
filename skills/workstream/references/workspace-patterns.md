# Workspace patterns

Choose a shape from the task's dependency structure. These are layouts, not instructions to create every directory shown. Follow the skill's placement and Git boundaries before creating anything.

## Sequential stages

Use an ordered sequence when each stage needs accepted output from the previous one.

```text
<workspace>/
  AGENTS.md
  inputs/
    records.csv
  tasks/
    01-prepare/
      CONTEXT.md
      working/
      RESULT.md
    02-assess/
      CONTEXT.md
      working/
      RESULT.md
```

For a generic records assessment, preparation preserves the original records and writes a checked derived file. Assessment reads that file and the preparation result, verifies the checks it relies on and answers the overall question. The root points to the assessment result as final.

Numbers express dependency order, not completion. Do not create a pending stage's result before it has been attempted. Keep task-local artifact paths relative to their contract or result; use resolved locations when briefing a separate agent.

## Parallel tasks followed by synthesis

Use independent tasks when their outputs can be checked without waiting for one another.

```text
<workspace>/
  AGENTS.md
  inputs/
    records.csv
  tasks/
    coverage/
      CONTEXT.md
      working/
      RESULT.md
    consistency/
      CONTEXT.md
      working/
      RESULT.md
    synthesis/
      CONTEXT.md
      working/
      RESULT.md
```

For a dataset review, coverage can count and classify records while consistency checks their validity. Both read the same input snapshot. The synthesis contract requires accepted results from both, states how to reconcile disagreements and identifies what cannot be concluded if either check is unavailable. The parent changes root status; workers own only their task directories.

If consistency is blocked by a missing schema, its result explains the missing input and which findings remain unavailable. Synthesis must not call the dataset valid on the strength of coverage alone. It can record a blocked outcome or, if the objective permits one, an explicitly partial answer. Starting synthesis does not mean its prerequisites have passed.

## Comparable records

Use a collection when the work applies one contract to independent subjects rather than transforming one result through a sequence.

```text
<workspace>/
  AGENTS.md
  shared/
    comparison-rules.md
  records/
    option-a/
      CONTEXT.md
      working/
      RESULT.md
    option-b/
      CONTEXT.md
      working/
      RESULT.md
  tasks/
    compare/
      CONTEXT.md
      RESULT.md
```

Record the comparison method once in shared guidance. Each subject's contract identifies its sources and any exceptions. The comparison task checks whether the evidence is actually comparable before choosing between subjects. A collection need not have a comparison task if the objective is just independent records.

## Linked research notes

When questions branch or findings refer to several sources, retain linked evidence notes alongside the task results. Do not invent an execution order for unrelated questions. Keep the task map explicit about which conclusions depend on which evidence, and distinguish a source note from an attempted task that needs its own result.

## Retries and changed inputs

Use a new attempt directory or preserve the prior result and working before reusing the current paths. Point the root to the current attempt. Identify which input version each result describes and why an earlier attempt was superseded.

For example, if a source snapshot changes after coverage completes, preserve that result but mark it unusable for the new snapshot. Recheck coverage before combining it with a new consistency result. A changed byte hash is a reason to investigate invalidation, not permission to silently rewrite evidence.

## Choosing the boundary

- Give a task one independently checkable outcome. Split it when a different input contract, write owner or review gate is needed.
- Keep raw inputs, reusable instructions and run outputs distinct. Reference original inputs in place when copying them adds no value.
- Create shared guidance only when multiple tasks need it. A single-task workspace can contain just routing, one contract, retained working and one result.
- Keep state and instructions readable as files. Do not introduce a database, scheduler, manifest format or dependency installation to express a task map.
