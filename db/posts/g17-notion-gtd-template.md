---
title: "How to Build a GTD System in Notion from Scratch"
slug: "notion-gtd-template"
published_at: "2025-08-02T09:00:00Z"
excerpt: "Build a GTD system in Notion from scratch with two databases, relations, filtered views for contexts and a weekly review page. Step-by-step template."
---

[Notion](https://www.notion.com?via=andrey) doesn't come with Getting Things Done built in. That's both its weakness and its appeal. You get pages and databases, relations and filtered views, and you assemble the GTD structure yourself. Done well, a **GTD system in Notion** gives you one place where actions, projects and all their supporting notes live side by side. Done badly, it becomes a beautiful dashboard you never open.

This guide walks through building a minimal, working Notion GTD template from scratch: two databases, a handful of views and a weekly review page.

## Is Notion a good fit for GTD?

Be honest about the trade-offs before you build.

**Where Notion shines:**

- Project support material lives right inside each project page
- Reference notes, links and documents sit in the same workspace
- Relations connect actions to projects, and rollups can summarise them
- Views (table, board, list, calendar) let you slice the same data many ways
- Templates make repeat structures like a weekly review quick to create

**Where it struggles:**

- Quick capture is slower than in dedicated task apps
- There are no true defer dates that hide tasks automatically; you build that with filters
- It's easy to over-engineer

I tried running everything in Notion early in my GTD journey. In the end I moved actions into [Things 3](https://culturedcode.com/things/?via=andrey), which I describe in [how to use Things 3 for GTD](/things-3-gtd-setup), and kept Notion for project support material and reference. That combination works well for me. But plenty of people run full GTD in Notion happily, so here's how.

## The core structure: two databases

Keep it to two main databases. You can add more later, but most Notion GTD setups fail by starting with six.

### Database 1: Actions

Create a full-page database called **Actions** with these properties:

- **Name** (title): the next action, starting with a verb
- **Status** (status or select): Inbox, Next, Waiting, Someday, Done
- **Context** (multi-select): @Calls, @Computer, @Errands, @Home, @Office, @Agendas, @Anywhere
- **Project** (relation): links to the Projects database
- **Start date** (date): don't show before this date
- **Due date** (date): real deadlines only
- **Waiting on** (text): who you're waiting for, used with the Waiting status
- **Created** (created time): added automatically

### Database 2: Projects

Create a second full-page database called **Projects**:

- **Name** (title): the outcome, for example "Website relaunched"
- **Status** (select): Active, On hold, Someday, Complete
- **Area** (select): Home, Health, Finances, Work, Learning
- **Actions** (relation): the reverse side of the Project relation
- **Open actions** (rollup): count of related actions whose status isn't Done
- **Last reviewed** (date): updated during the weekly review

The rollup is the clever part. A project with zero open actions is stalled, and you can build a view that shows exactly those.

## Building the GTD views

Views turn a database into GTD lists. Add these to the Actions database:

1. **Inbox**: filter Status = Inbox. Sort by Created, newest first.
2. **Next Actions by context**: filter Status = Next, and Start date is empty or on or before today. Group by Context. This is your main working list.
3. **Waiting For**: filter Status = Waiting. Show the Waiting on and Created columns so you can see who owes you what and since when.
4. **Someday/Maybe**: filter Status = Someday.
5. **Calendar**: calendar layout using Due date, for hard deadlines.
6. **Errands** (optional): filter Context contains @Errands and Status = Next. Handy on your phone.

Add these to the Projects database:

1. **Active projects**: filter Status = Active, group by Area.
2. **Stalled projects**: filter Status = Active and Open actions = 0. This should be empty after every review.
3. **On hold / Someday**: filter Status is On hold or Someday.

## Writing actions that work in Notion

Because Notion shows only what you type, the quality of each action matters a lot. "Website" in a database looks no better than on paper. Write each action as a concrete physical step, as covered in [how to write good next actions](/gtd-next-actions). For example, "Email Anna the new homepage copy for review" instead of "homepage".

## Project pages as support material

Here's where Notion beats most task apps. Open any project and the page body is yours. A simple project page template:

- **Purpose**: one or two lines on why this project exists
- **Outcome**: what "done" looks like
- **Linked actions**: an inline view of the Actions database filtered to this project
- **Notes**: meeting notes, research, decisions
- **Resources**: links, files, contacts

Save this as a database template in Projects so every new project starts with the same skeleton. If you need a refresher on what counts as a project, see [the GTD projects list](/gtd-projects-list).

## Making capture faster

Capture is Notion's weak spot, so reduce the friction:

- Set the Actions database's default status to Inbox, so anything added lands there
- Add a link to the Inbox view to your sidebar favourites
- On mobile, keep the Inbox view one tap away
- Use the web clipper to capture articles and links
- Don't fill in properties at capture time; that's what clarifying is for

If capture still feels too slow, it's perfectly fine to capture in a notes app or on paper and move items into Notion when you process.

## A weekly review page in Notion

Create a page called **Weekly Review** with a checklist and linked views of the databases. A template:

1. Empty all inboxes, including the Notion Inbox view
2. Review Next Actions; mark finished items Done
3. Check the Calendar view for the past and next two weeks
4. Review Waiting For; add follow-up actions where needed
5. Open Active projects; for each, confirm there's a next action and set Last reviewed to today
6. Check Stalled projects, which should be empty
7. Review Someday/Maybe and promote or delete

Turn it into a page template you duplicate each week. For the reasoning behind each step, read [the GTD weekly review checklist](/gtd-weekly-review).

## Common Notion GTD mistakes

- **Too many databases.** Start with Actions and Projects. Add Areas or Goals only when you feel the need.
- **Too many properties.** Every property is something to fill in. Remove anything you don't filter by.
- **Building instead of doing.** If you've spent a weekend on icons and covers, stop and process your inbox.
- **Skipping the stalled projects view.** It's the most useful safety net in the system.

## FAQ

### Can Notion AI help with GTD?

It can help draft project outlines or summarise notes on a project page. Keep the core decisions, like defining next actions, in your own hands.

### Do I need a paid plan to run GTD in Notion?

The setup in this guide uses standard pages, databases, relations, rollups and views. Check Notion's current plans to confirm what's included for your use.

### How do I handle recurring tasks?

Create the task again after completing it, or use a database template for repeating routines. A dedicated task app handles recurrence more smoothly.

### Should I use Notion for actions or only reference?

Try both. If you capture and act from your phone a lot, a dedicated app for actions plus Notion for reference is often easier.

## Getting started

Start with the two databases, the Next Actions view and the weekly review page. Use it for two weeks before adding anything. You can [try Notion](https://www.notion.com?via=andrey) and build this GTD system in a single evening.
