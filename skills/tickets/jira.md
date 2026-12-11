# Jira

Driven through `acli`. Descriptions and comments are ADF, a JSON document tree; markdown passed to `acli` is stored as literal text.

## Writing ADF

- Pass ADF as a file: `--description-file` on create and edit, `--body-file` for comments, or the `description` field of `--from-json`. An inline `--description` or `--body` string strips headings and marks; a file keeps them, code-block languages included.
- Build the JSON with code, not by hand. A newline inside a code block must be `\n` in the JSON string. Write the file to the session temp directory and delete it afterwards.
- Envelope: `{"version":1,"type":"doc","content":[...]}`. `version` is required, and malformed ADF is rejected with a 400.

| Node | JSON |
|---|---|
| Heading | `{"type":"heading","attrs":{"level":3},"content":[{"type":"text","text":"Problem"}]}` |
| Paragraph | `{"type":"paragraph","content":[{"type":"text","text":"..."}]}` |
| List | `{"type":"bulletList","content":[{"type":"listItem","content":[{"type":"paragraph","content":[...]}]}]}`, same for `orderedList` |
| Code block | `{"type":"codeBlock","attrs":{"language":"json"},"content":[{"type":"text","text":"..."}]}` |
| Inline code | `{"type":"text","text":"foo","marks":[{"type":"code"}]}` |
| Link | `{"type":"text","text":"label","marks":[{"type":"link","attrs":{"href":"https://..."}}]}` |

- A `listItem` wraps a `paragraph`; text directly inside it is invalid.
- Text in a `codeBlock` carries no marks, and a `code` mark cannot share a text node with `strong` or `em`.

## Creating

```bash
acli jira workitem create --from-json ticket.json
```

```json
{"projectKey":"KEY","type":"Task","summary":"...","description":{"version":1,"type":"doc","content":[]},
 "parentIssueId":"KEY-1","additionalAttributes":{"components":[{"name":"..."}]}}
```

- Fields the flags lack, such as components and custom fields, go in `additionalAttributes`. `parentIssueId` also sets an epic as parent, although `--generate-json` describes it as sub-task only.
- Leave `assignee` out and assign afterwards with `acli jira workitem assign --key KEY --assignee @me`. An assignee in the create call can fail with "cannot be assigned issues" for a user the separate assign accepts.
- Before retrying a failed create, search for the item (`created >= -1d` and a summary match) so the retry cannot make a duplicate.

## Updating

- `acli jira workitem edit --key KEY --description-file desc.json --yes`.
- Start from the current ADF (`acli jira workitem view KEY --fields description --json`), never from the rendered text. Copy `media`, `mediaSingle`, `mediaGroup`, `mediaInline`, `inlineCard`, `blockCard` and `embedCard` nodes and their containing blocks verbatim: retyped, they lose screenshots and smart links. Compare those nodes before sending and after.
- Status: `acli jira workitem transition --key KEY --status "In Progress" --yes`.

## Reading and checking

- `acli jira workitem view KEY --fields "*all" --json` returns the raw fields, with the description as ADF.
- The plain `view` output is no check: it omits fields such as parent and components even when asked for them, runs each heading into the next paragraph, and flattens tables. Read fields from the JSON and check formatting in the browser.
- After a create or edit, read back the parent, components, assignee and section headings from the JSON.
- JQL: `reporter = currentUser()`, `parent = KEY`. Square brackets in a text search need escaping: `summary ~ "\\[TAG\\]"`. `search --fields` rejects `parent`; use `view --json` per item.
