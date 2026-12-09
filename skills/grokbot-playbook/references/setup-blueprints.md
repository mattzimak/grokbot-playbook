---
title: Grok Bot - setup blueprints
review_by: 2027-03-09
---

<!-- grokbot-playbook reference, generated 2026-12-09 from the maintainer's Grok Bot wiki. Edit the wiki and re-run the sync, not this file. -->
# Grok Bot - setup blueprints

Two account shapes cover most setups: an owner's own account, and an account for a client business. Each blueprint applies the [best practices](best-practices.md) to one shape. Settings are named as the vendor's documentation names them on 2026-12-09; the app changes often, so a setting that has moved is looked up on the vendor's page before it is assumed gone.

## Before either account

| Step | Setting or action |
|---|---|
| Plan | One plan per account (Premium or higher); a team seat if the business wants Team Bots |
| Identity | A sign-in identity per account; no shared login between the owner's account and a client's |
| Privacy | Privacy Mode on in the account settings (not the legacy mode, which blocks Grok Bot) |
| Spend | Auto Top-up off; a low monthly additional-usage limit (prepaid credit does not raise it, and a running task can pass it slightly); usage alerts on; a week that keeps running out moves the plan up a tier rather than into additional usage |
| Merge offers | Declined, every time |
| Auto Review | On, and checked: with it off, custom rules are not used |
| Own computer | Settings, Computer, "Execution on this computer": Never allow |
| Network | No important or client social account logged in to the bot's browser; one login per platform per account, because a second login replaces the first; Route traffic through this computer off except during a supervised session |
| Templates | An imported template's skills and routines read first, and its routines paused until each has run once by hand; templates shared only from an account without client or financial facts |
| Sidebar | The primary bot pinned; sections created before the bots that go in them |
| Repository | A private repository for the account: rules, bot cards, skills, notes files, scripts, schedule definitions and the login list, so the computer can be rebuilt from it. The bots' key reads the rules and writes drafts to a branch that only a person merges |
| Shared room | Nothing depends on group chats, which went read-only for some users for a day on 2026-11-30 and are planned to become read-only: one coordinator bot, rules as skills, state in a repository file, and a Slack or Teams channel as the room |

## Blueprint A - the owner's own account

For an owner who directs their own work: research, writing, a product, personal administration.

**Roster.** The primary bot as front door, and at most four specialists, for example:

| Bot | Job in one sentence | Wakes on |
|---|---|---|
| Primary bot | Takes requests, routes them, reports what is broken or needs a decision | Chat; failures from routines |
| Research | Watches named sources and returns findings with a link for each | A weekly routine or a page watch |
| Writing | Drafts in the owner's voice from the research and saved examples | A request |
| Builder | Plans changes to the owner's own projects and hands the coding to a coding agent | A request |

**Connections.** Mail through a forwarded address, not the main inbox, and never the mailbox that receives the owner's password resets. A document tool connected to a page tree made for the bots, not the whole workspace. A task tool for the bots' work. A business system the bots use daily reached through its own connector with a narrow tool list. No database connector to an organization that holds anything a bot must not read.

**Coding agent.** The builder bot plans and hands over; it does not code. The handoff carries the task, an acceptance test and a review level; the coding agent returns test, type-check, lint and build results with a pull request, and a person merges. The coding agent's command-line tool runs on the bots' computer under a dedicated login, with approvals on, a separate repository user limited to the owner's named repositories, a fallback rule ("if the tool fails, do the task without it and say so") and a reminder before the login expires. Where the bot refuses that tool, as it did from about 2026-11-06 [VERIFY whether it still does], a narrow bridge to a coding agent on the owner's own machine takes over, which also keeps every coding login off the shared computer. Cursor cloud agents draw on the same weekly pool, so they start only on request.

**Rules (Settings, General, Bot).** Ask first, one rule per action: sending anything outside the account, publishing, deleting, paying, submitting a form, signing up for an account, installing software, adding a connector. Allow automatically: reading the connected tools the routines need.

## Blueprint B - a client business account

For a business whose work a bot team supports, set up by an outside builder.

**Ownership.** The business owns the account, pays the plan and holds the sign-in. The builder works as an invited person or with a temporary login that is removed at handover. Nothing of the builder's own (logins, coding agent, memory) goes into the account.

**Roster.** The primary bot as front door and three or four specialists named after the business's areas of work, for example market research, outreach drafts, content drafts, and a watch on deadlines or calls for applications. A business that runs on incoming work splits by inbound stream: the front door receives mail, meeting notes and form entries and routes each item by kind, and a stream gets its own bot only when its volume justifies one ([Mike Weisman, 03:14](https://youtu.be/yb8Vq-l7Mis?t=194), who sells a community). A bot is added only for work done by hand the same way for weeks ([Serop Baghdadlian, 15:28](https://youtu.be/hGguYFncLUI?t=928), who sells a cohort); builders report settling on two team bots once one process is mapped (r/GrokBot [1y7r4mj](https://www.reddit.com/r/GrokBot/comments/1y7r4mj/)) [VERIFY].

**What stays out.** Customer and guest records, payments and accounting, contracts and negotiated terms, and anything the business may not process in the United States. These stay in the business's own systems, and an automation tool passes the bots only the part of a record a task needs.

**People data.** A prospect list with named people is personal data even when it comes from public profiles. Before the first record the business accepts the vendor's processor terms and a transfer basis, keeps the fields to company, role and a published business address, and has an erasure path that reaches the repository, the chats and the bots' memory. A list of companies without names avoids most of this.

**Connections.** Public sources first: websites, registers, public channels. A business system the bots need is reached through a connector with a key the business can revoke, a tool list limited to the role, and changes proposed rather than written. Mail reaches the bots by forwarding; replies go out from a person's mailbox after approval. An account that never sends connects no mail, chat or publishing app at all, and blocks every writing tool except the write to its repository.

**Who approves.** Approval cards reach the person signed in to the account, and a card raised by a routine, a trigger, an incoming message or another bot expires after 30 minutes. People in the business who do not use the account therefore receive drafts outside it: the automation tool takes them from the repository and posts them where the team already works. A table in the repository names, for each kind of action, the approver, the channel and the time allowed to answer. Staff reach the bots through one channel per function with the Slack trigger, not a seat, and the bot posts there under its own identity (r/GrokBot [1xjhjry](https://www.reddit.com/r/GrokBot/comments/1xjhjry/), [1xf020m](https://www.reddit.com/r/GrokBot/comments/1xf020m/)).

**Fixed steps outside.** Page watches, deadline lists and calendar reads run in the business's automation tool, which calls a routine's webhook with only the part of a record the task needs; the payload is a record for a fixed action, never an instruction. Each routine writes a dated file when it finishes, and the automation tool alerts the routine's owner when the file is missing.

**Rules.** The same Ask first list as blueprint A, plus contacting any person outside the business. Check-ins turned off by a support request if the account holds anything sensitive. Drafts stay on in every bot.

**Handover and exit.** The builder's access is removed and the logins on the computer are listed for the business. When the account is closed, connected apps are disconnected, Vault and the computer are cleared, and the plan is cancelled, in the order the vendor gives for removing access.

## Write access, step by step

Any bot that writes to a business system climbs the ladder the vendor used for its own support bot ([case study](https://x.ai/news/grok-bot-customer-support); [admin workshop, 04:12](https://youtu.be/NhrXdX_93Hc?t=252)):

1. Connected read-only.
2. Shadow: the bot drafts every write and a person approves each one.
3. A routine runs the shadow work on a trigger.
4. Approved writes: a backup before, a read-back after.
5. Automation of proven flows only: a flow that has passed unchanged moves to Always allow or to a script.
6. A feedback loop: each correction becomes a check or a rule.

A bot moves up a step on measures (drafts approved unchanged, errors, usage per run), not on elapsed time. The vendor's figures for its support bot are not used as benchmarks.

## Rollout for both

| Week | Work |
|---|---|
| 1 | Primary bot only, started early in a fresh usage week. Give it the repository and the connections; let it take stock; do each recurring task once in chat |
| 2 | Create the specialists whose first task worked. Daily five-line brief while the owner supervises; the usage meter read daily against a seventh of the week |
| 3 | Save the methods that worked as skills; remove bots that were not used |
| 4 | Turn stable tasks into routines on event triggers, each with an ID check, a self-trigger line and a daily heartbeat; move fixed steps to scripts or an automation tool; switch reporting to failures only |

## First-day checklist

- [ ] Privacy Mode on, merge offer declined, Auto Top-up off, a low monthly additional-usage limit
- [ ] The account's repository created and given to the primary bot
- [ ] Auto Review on and checked; execution on the owner's computer set to Never allow
- [ ] Ask first rules written and tested with a harmless action on every path: each connector, a send from the bot address, a form submitted on a test page
- [ ] Per-tool settings set on every connector (reads allowed, writes need approval, the rest blocked)
- [ ] No card in Vault; Confirm purchases on
- [ ] Scripts, schedule definitions and a list of every login on the computer, kept in the repository
- [ ] No important or client social account in the bot's browser; Route traffic off
- [ ] The mailbox that receives the owner's password resets not connected
- [ ] Imported templates read, their routines paused
- [ ] Notifications on for every bot that runs routines
- [ ] The bot email address name chosen with care (it cannot be changed)
- [ ] A support request to turn check-ins off, where the account holds sensitive material

## Sources

The vendor documentation at https://docs.grok.com/grok-bot/ (Get started, Approvals security and privacy, Initiative, Vault, MCP support, Computers, Security FAQ, Settings and notifications, Teams and Enterprises), the Extra usage page and the release log, read 2026-12-08 and rechecked 2026-12-09, and the vendor's support-bot case study. The practices behind each step are cited on [Best practices](best-practices.md) and the pages it links to.
