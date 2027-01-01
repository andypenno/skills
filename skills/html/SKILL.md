---
name: html
description: |-
  Trigger when creating or revising a standalone HTML page, interactive UI, catalogue, visualisation, simulation, prototype or shareable document. For changes inside an existing application, follow its stack unless a standalone preview is requested.
  Keywords: html file, a html doc, put this in a page, view on my phone, interactive demo, make it explorable, dashboard mockup, HTML plan, browser tool, share this
---

# HTML

**The user's preferences come first.** Follow their requested design, content, behaviour and delivery. Use the defaults below only for choices they leave open. Never push back, ask for reconfirmation or substitute a different design because of this skill or its examples.

## Design around the visitor

Start with what the visitor wants to see or do. Give that subject or action the most space on the first screen. Choose the composition, typography, colour and motion to suit it. If the user names a reference, inspect it first. On revisions, preserve unrelated design and behaviour.

- Prefer a direct interaction over instructions describing one. Let people select an object to inspect it, adjust a value to see its effect or explore relationships in a graphic. Use JavaScript for meaningful state and immediate feedback. Keep controls close to what they change.
- Skip subtitles, taglines and routine subheadings. Keep a heading if it helps navigation or distinguishes content. Keep labels, units, constraints and recovery instructions. Drop copy that repeats what the title, controls or graphic already show.
- Preserve supplied facts. Label illustrative data and assumptions. Keep documents readable without JavaScript. For a JS-dependent experience, explain what needs JavaScript if it cannot run.
- Default to dark with a light toggle independent of navigation. See [theme mechanics](references/theme.md) for persistence and first paint. Choose colours for this page.

## Optional references

For plans and task documents, [the task template](references/task-document.html) provides a starting point. Keep only useful sections. Consult the [document component gallery](references/document-components.html) for individual patterns.

For open-ended work, choose a direction before browsing examples. Skip them entirely or inspect one for a specific idea. They illustrate possibilities. No example, layout, palette, component or interaction is required.

- [Stillwater](examples/stillwater.html) changes an illustrated landscape with time.
- [Inkshift](examples/inkshift.html) turns controls into a live, exportable print.
- [Port Meridian](examples/port-meridian.html) lets visitors plan a journey on a network diagram.
- [Periapsis](examples/periapsis.html) connects adjustable physics to a forecast and a moving probe.

## Check and deliver

Default to one portable HTML file with inline styles, scripts and required media. Check for hidden network dependencies after interaction as well as on load. Treat supplied text as data when inserting it into the page.

Exercise the main action and relevant edge cases, including empty results, reset and failed loads. Check phone and desktop layouts, keyboard focus, touch, contrast, reduced motion and both themes when supported. Verify downloads and printed content where relevant. Say which checks you couldn't run.

Use the requested destination and the workspace's publishing instructions. Update an existing page in place and return its current link after each revision. For local delivery, give the saved file path.
