---
title: "A Notion GTD Dashboard: Databases, Relations and Views"
slug: "notion-gtd-dashboard"
published_at: "2026-08-27T09:00:00Z"
excerpt: "Build a Notion GTD dashboard with linked databases, relations, rollups and filtered views so your inbox, next actions and projects sit on one page."
---

A [Notion](https://www.notion.com?via=andrey) GTD dashboard is a single page that pulls your inbox, next actions, projects and waiting-for items into one place, each as a filtered view of the same underlying databases. It is the part of a Notion setup that makes the system feel like an app instead of a pile of pages. Once the databases are in place, the dashboard is where you spend most of your time.

This guide focuses on the dashboard layer: which databases you need, how to relate them, and which views to put on the page. If you want the full build from an empty workspace, see [how to build a GTD system in Notion from scratch](/notion-gtd-template) first.

## Why a dashboard instead of separate pages

Notion is flexible enough to hold every GTD list, but flexibility has a cost. If your Next Actions, Projects and Waiting For lists each live on their own page, you click around constantly and the system starts to feel slow.

A dashboard solves this by showing several linked views of your databases on one page. You see what matters for today and this week without navigating. In GTD terms, it is your engage screen, with links into the organize and reflect layers when you need them.

Personally, I use Notion for project support material and reference rather than actions, because I prefer a dedicated task app for quick capture. I did run my actions in Notion for a while before moving them to [Things](https://culturedcode.com/things/?via=andrey), and plenty of people run their whole system this way happily.

## The databases behind a Notion GTD dashboard

Keep the number of databases small. Three is enough for most people.

### 1. Actions

Every task lives here, including inbox items. Suggested properties:

- **Name** (title)
- **Status**: Inbox, Next, Waiting, Scheduled, Someday, Done
- **Context**: multi-select or select, e.g. @Computer, @Calls, @Errands, @Home, @Agendas
- **Project**: relation to Projects
- **Start date**: when it becomes relevant (your tickler)
- **Due date**: real deadlines only
- **Waiting on**: text or person, for delegated items
- **Energy**: Low, Medium, High (optional)

### 2. Projects

One row per outcome. Properties:

- **Name**, written as an outcome
- **Status**: Active, On Hold, Someday, Complete
- **Area**: relation to Areas
- **Actions**: the reverse side of the relation from Actions
- **Next action count**: a rollup counting related actions with Status = Next
- **Review date**: date of last review

The page body of each project is where support material goes: notes, links, meeting minutes. This is the area where Notion is strongest.

### 3. Areas

Your areas of focus: Work, Home, Health, Finances and so on. Relate them to Projects. A rollup of active projects per area gives you a quick balance check during the review.

## Relations and rollups that do real work

Relations connect the databases; rollups summarize across them. Three are especially useful:

1. **Next action count on Projects.** Filter the Projects view to Active projects where this count is zero. That gives you a "stalled projects" list, which is the most common GTD failure point.
2. **Open actions per area.** A rollup on Areas shows where work is piling up.
3. **Project status on Actions.** Roll up the project's status into each action. Then filter Next Actions to hide actions from On Hold or Someday projects automatically.

Do not go further than you need. Every extra formula is something to maintain, and the point is a trusted system, not a beautiful spreadsheet.

## Building the dashboard page

Create a page called "GTD Dashboard" and add linked views of your databases. Here is a layout that works well, from top to bottom.

### Top: Inbox and quick capture

- A linked view of Actions filtered to Status = Inbox, as a list.
- Items added directly in a filtered view usually pick up the filter's values, so new entries land with Status = Inbox.

Quick capture in Notion is weaker than in dedicated task apps, so keep this view right at the top. On mobile, bookmark the dashboard so capture is one tap away.

### Upper middle: Today and Next Actions

- **Today**: Actions where Start date is on or before today and Status is Next or Scheduled, sorted by due date.
- **Next Actions by context**: Actions with Status = Next, grouped by Context, as a list or board. Add a filter to hide future start dates.

Grouping by context is the heart of GTD engagement. You look at the group that matches where you are and pick something. [GTD contexts explained](/gtd-contexts) covers how to choose contexts that fit your day.

### Lower middle: Waiting For and Agendas

- **Waiting For**: Actions with Status = Waiting, sorted by start date or created time, showing the Waiting on property.
- **Agendas**: Actions with Context = @Agendas, grouped by person if you add a person property.

The [Waiting For list guide](/gtd-waiting-for-list) explains how to word these entries so follow-up is easy.

### Bottom: Projects

- **Active projects**: a gallery or table filtered to Status = Active, showing Area and Next action count.
- **Stalled projects**: same view filtered to Next action count = 0.

### Sidebar or toggle: review links

Add a toggle block containing links to the Someday view, the Areas database and a weekly review checklist page. Keeping them in a toggle keeps the dashboard calm during the week.

## Using the dashboard in your weekly review

The dashboard makes the review almost mechanical:

1. **Get Clear**: empty the Inbox view to zero by setting status, context and project on each item.
2. **Get Current**: scan Today and Next Actions, mark finished items Done, check Waiting For, and work through Stalled projects until each has a next action.
3. **Get Creative**: open the Someday view and promote anything you are ready to commit to.
4. Update the Review date on each project you looked at.

## Keeping it fast

Notion pages with many linked views can feel sluggish. A few habits help:

- Limit each view to the properties you actually need.
- Use list views rather than tables for doing views.
- Archive done actions periodically by filtering them out everywhere and moving very old ones to an archive database if needed.
- Resist adding new views until you have used the current ones for a few weeks.

## FAQ

### Can Notion AI help with a GTD dashboard?

Notion AI can help draft or summarize text on project pages. Whether it fits your workflow is a personal choice; the dashboard works fine without it.

### Do I need templates to build this?

No. Notion templates can save time, but building the three databases yourself means you understand every property, which makes the system easier to trust and fix.

### Should contexts be select or multi-select?

Select is simpler and keeps grouping clean. Use multi-select only if many actions genuinely fit more than one context.

### Is Notion good enough as a GTD task manager?

For people who live in Notion all day, yes. If you need fast capture on your phone and reliable reminders, a dedicated task app plus Notion for reference is often a better split.

If you want a flexible home for projects and reference with a dashboard you shape yourself, you can [try Notion](https://www.notion.com?via=andrey) and build the three databases above in an afternoon.
