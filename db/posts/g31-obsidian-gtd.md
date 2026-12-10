---
title: "GTD in Obsidian: A Plain-Text Productivity System"
slug: "obsidian-gtd"
published_at: "2026-01-31T09:00:00Z"
excerpt: "Build GTD in Obsidian with plain Markdown files, a simple folder structure and the Tasks and Dataview plugins for context lists, projects and weekly reviews."
---

[Obsidian](https://obsidian.md?via=andrey) is a note-taking app built on local Markdown files. It isn't a task manager, but with a sensible folder structure and a couple of community plugins it can run a complete Getting Things Done system. If you like plain text, want your data in files you own, and already keep notes in Obsidian, running GTD in Obsidian is worth considering.

This guide shows a practical setup: folders, file formats, task syntax, plugin queries and a weekly review routine.

## Why use Obsidian for GTD?

Obsidian has a few qualities that suit GTD:

- **Plain text.** Your system is a folder of Markdown files. You can open them in any editor, back them up anywhere and keep them for decades.
- **Linking.** Projects can link to reference notes, meeting notes and people, which makes project support material easy to navigate.
- **Community plugins.** The Tasks and Dataview plugins can collect tasks from all your notes into filtered views.
- **One place for notes and actions.** Reference and actions live side by side.

The trade-offs are real: quick capture on a phone is slower than in a dedicated task app, there are no built-in reminders in the way task managers have, and you'll do some setup. If you want a system that works out of the box, a dedicated app will be easier.

## A simple folder structure

Keep it flat. A structure like this works well:

- `00 Inbox.md`: a single note for quick capture
- `Projects/`: one note per active project
- `Areas/`: one note per area of responsibility (optional)
- `Lists/`: notes for Single Actions, Waiting For, Someday Maybe, Agendas
- `Reference/`: everything you want to keep but not act on
- `Reviews/`: weekly review notes
- `Archive/`: completed projects

You can add more later. Start with less.

## Capture: the inbox note

Create a note called `00 Inbox` and pin it. Everything new goes there as a list item. On your phone, open the note and add a line. Some people prefer a dedicated capture app on mobile and paste into the inbox later; that's fine, as long as there's one place you process from.

During processing, each line gets clarified and moved to the right file, then deleted from the inbox.

## Writing tasks in plain text

Obsidian uses standard Markdown checkboxes:

- `- [ ] Call the plumber about the leak #calls`
- `- [ ] Draft the project outline #computer`
- `- [ ] Buy picture hooks #errands`

Use tags as contexts. Short, consistent tags like `#calls`, `#computer`, `#errands`, `#home`, `#office` and `#anywhere` work best. With the Tasks plugin you can also add dates for real deadlines and start dates for items you don't want to see yet.

Write every task as a concrete next action with a verb. "Plumber" isn't a task; "Call the plumber about the leak" is. My guide to [writing good next actions](/gtd-next-actions) goes deeper.

## Project notes

Each active project gets its own note in `Projects/`. A simple template:

1. **Outcome**: what done looks like, in one sentence.
2. **Why**: the purpose, briefly.
3. **Next actions**: checkboxes with context tags.
4. **Notes**: brainstorming, links to reference, meeting notes.

Because tasks live inside project notes, the project and its support material stay together. That's one of Obsidian's biggest advantages over a pure task manager.

## Building context lists with plugins

This is the part that turns Obsidian into a GTD tool. The two plugins people use most are Tasks and Dataview.

### Tasks plugin

Tasks lets you write a query in a code block that collects open checkboxes from across your vault. For example, a note called `@Calls` might contain a query that shows all incomplete tasks tagged `#calls`, excluding the Someday Maybe file. Create one note per context and you have your next-actions lists by context.

### Dataview plugin

Dataview lets you query notes and their properties. It's useful for the Projects list: a query listing every note in `Projects/` with its status, so you can see all active projects in one view. You can also list projects that have no open tasks, which is a quick way to catch stalled projects.

Exact query syntax changes from time to time, so check each plugin's documentation when you set them up.

## Waiting For, Someday/Maybe and Agendas

These are simple notes.

- **Waiting For**: one line per item with the person and date. "- [ ] Report draft from Priya, asked 12 Jan #waiting".
- **Someday Maybe**: an unordered list of ideas. Keep checkboxes out of this file, or exclude it from task queries, so these don't show up as live actions.
- **Agendas**: one heading per person or meeting, with items to discuss below.

## Reference

Obsidian is excellent as a reference system. Notes are searchable, linkable and portable. File reference by topic in `Reference/`, and link to it from project notes. For general advice on what to keep and how to name it, see [GTD reference filing](/gtd-reference-filing).

## The weekly review in Obsidian

Create a weekly review template in `Reviews/` and make a new note from it each week. The template can include:

- Process `00 Inbox` to empty.
- Collect loose notes from other apps and paper.
- Review the calendar, past and upcoming.
- Open each context list and remove anything done or stale.
- Check the stalled-projects query and add next actions.
- Review Waiting For and follow up.
- Read Someday Maybe.

A dated review note gives you a running log, which is a nice side effect of plain text. For the full checklist, see [the GTD weekly review](/gtd-weekly-review).

## Combining Obsidian with a task app

Many people find a hybrid works best: actions in a dedicated app, everything else in Obsidian. For example, [Things 3](https://culturedcode.com/things/?via=andrey) or [Todoist](https://todoist.com?via=andrey) for next actions, reminders and quick capture, with Obsidian holding project notes and reference.

That's close to how I work, except my reference lives in [Notion](https://www.notion.com?via=andrey) rather than Obsidian. The principle is the same: a fast task app for doing, a rich note tool for knowing. If you're a plain-text fan, Obsidian is a natural choice for the knowing half.

## Tips for a plain-text GTD system

- **Keep tags consistent.** A typo like `#call` instead of `#calls` hides tasks from your queries.
- **Don't nest too deeply.** Flat folders make queries simpler.
- **Archive finished projects** so your queries stay fast and clean.
- **Use templates** for projects and reviews to save setup time.
- **Resist endless tinkering.** A plugin-heavy vault can become a hobby rather than a system.

## FAQ

### Can Obsidian replace a task manager for GTD?

It can, especially with the Tasks and Dataview plugins. The main gaps are mobile quick capture and reminders, which some people cover with a separate app.

### Which plugins do I need for GTD in Obsidian?

Tasks and Dataview are the most common. Tasks collects checkboxes into filtered lists; Dataview queries notes and properties, useful for the projects list.

### How do I handle contexts in Obsidian?

Use tags on each task, such as `#calls` or `#errands`, and build one query note per context.

### Is Obsidian good for GTD reference material?

Very. Local Markdown files are searchable, linkable and portable, which makes Obsidian a strong reference system even if you keep actions elsewhere.

## Get started

You can [download Obsidian](https://obsidian.md?via=andrey), create the folders above and an inbox note, and install the Tasks plugin. Run one week of capture and processing before adding anything more elaborate.
