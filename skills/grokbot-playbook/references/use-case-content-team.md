---
title: Grok Bot use case - content team
review_by: 2027-06-09
---

<!-- grokbot-playbook reference, generated 2026-12-09 from the maintainer's Grok Bot wiki. Edit the wiki and re-run the sync, not this file. -->
# Grok Bot use case - content team

A bot team runs the collecting, planning and finishing work of a video content pipeline, and a person keeps the taste and the writing. The case is documented by Louise de Sadeleer, who does marketing at the video editor Tella and runs her own content this way.

## The five stages

| Stage | What runs | Cadence | Result |
|---|---|---|---|
| Research | Outlier posts from a hand-picked list of creators: posts at twice the creator's median over the last 20 organic posts | weekly | Topics, hooks and transcripts worth studying |
| Research | Hooks from a saved collection of videos: the first two sentences of each, sorted by type | weekly | A hook database |
| Research | Trend digest from paid newsletters, Substacks and X: stories counted as signals | weekly | Rising trends with their sources |
| Research | One rising search keyword: in the niche, medium to low competition, high and growing volume | weekly | A video topic candidate |
| Planning | A planning session with one bot over the content calendar; optional calendar blocks for recording and scripting | Monday | The week's plan |
| Scripting | A group chat of a production bot and a trend bot proposes scored ideas | daily or weekly | Ideas with evidence |
| Scripting | Advisor skills check the person's own idea, hook and script | on request | Advice on a draft |
| Editing | From the phone: create the video project, add each link or screenshot to its media library, remove silences and filler words | per video | A project with its assets and a rough cut |
| Publishing | A skill finds a keyword-backed title, writes the description and chapters, and publishes | per video | A live video |

## The bots

| Bot | Role |
|---|---|
| Production bot | Knows how the person writes and which hooks they like; plans the week; files assets into video projects |
| Trend bot | Reads the sources and reports trends with their signals |
| Video platform bot | Keyword research, titles, descriptions, chapters |
| Group chat | Production bot and trend bot together, for ideas |

## Why an always-on bot suits content

- Ideas, hooks and B-roll turn up away from the desk. A link sent in chat is filed by a skill into the right database, so saving costs nothing in the moment ([03:02](https://youtu.be/vKobP6DkC1E?t=182), [19:25](https://youtu.be/vKobP6DkC1E?t=1165)).
- Trends are counted: a story is a signal, and a trend is a signal that several sources repeat ([15:39](https://youtu.be/vKobP6DkC1E?t=939)).
- A hook that works on a person can be reframed for a business subject, so hooks from other niches are kept ([12:49](https://youtu.be/vKobP6DkC1E?t=769)).
- Editing becomes easier when the assets are in the project before the edit. Collecting them while browsing removes the step that makes people stop ([34:34](https://youtu.be/vKobP6DkC1E?t=2074)).
- The bot is the intermediary between the tools: notes database, calendar, design tool, video editor, video platform ([43:25](https://youtu.be/vKobP6DkC1E?t=2605)).

## What the person keeps doing

- Choosing the creators to learn from. Creators chosen by a model drift away from the person's own direction ([09:30](https://youtu.be/vKobP6DkC1E?t=570)).
- Saving the hooks that worked on them.
- Writing the hooks and the scripts. The skills advise; they do not write.
- Recording, and the creative part of the edit.
- Approving what is published.

## Requirements

- A notes database for creators, hooks, trends and the calendar.
- A video editor that a bot can reach. Tella offers an MCP server with tools to edit, read transcripts, export and publish. A coding assistant editing local files is the alternative.
- A keyword research tool for video search.
- One skill per saving action; without it the bot files notes in the wrong place and at the wrong length ([32:30](https://youtu.be/vKobP6DkC1E?t=1950)).

## Limits

- The documented creator works for the video editor she demonstrates.
- The reported result, 6,500 new followers in three months, is self-reported and has no baseline `[VERIFY]`.
- Usage limits set the cadence. Daily research routines exhausted the plan and were moved to weekly.
- The idea pitch relies on a group chat. On 2026-11-30 the vendor switched group chats to read-only for some users and reverted the same day, and read-only is planned ([Eric Zakariasson](https://x.com/ericzakariasson/status/2127466884501029343)). The same pitch runs as the production bot consulting the trend bot, or in a Slack or Teams channel (see [Team design](team-design.md#group-chats)).
- The pipeline assists a person who writes; it does not produce the content.

## Sources

- [Build a 1 Person Media Machine With Grok Bot](https://www.youtube.com/watch?v=vKobP6DkC1E) - Greg Isenberg with Louise de Sadeleer.
- Tella MCP: https://www.tella.com/mcp (read 2026-11-22).
