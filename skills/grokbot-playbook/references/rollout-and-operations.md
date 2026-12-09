---
title: Grok Bot - rollout and operations
review_by: 2027-06-09
---

<!-- grokbot-playbook reference, generated 2026-12-09 from the maintainer's Grok Bot wiki. Edit the wiki and re-run the sync, not this file. -->
# Grok Bot - rollout and operations

A bot team is introduced over four weeks and then run on a short daily report. The sequence below is the one documented by a practitioner who runs a weekly newsletter with a bot team; the cadence rules are confirmed by a second practitioner who runs a content pipeline.

## One project per account

An account serves one project. Unrelated jobs in one account add files and context that mislead the bots, and they consume the usage allowance ([Billy Howell, 06:20](https://youtu.be/qQluNEfSVHk?t=380)). One heavily used newsletter left about a tenth of the weekly allowance ([07:29](https://youtu.be/qQluNEfSVHk?t=449)). A second business runs on a second account. For client work this means one plan per client, paid by or passed on to the client.

## The four weeks

| Week | Work | The owner's part |
|---|---|---|
| 1 | Build the team: a chief of staff and about three bots | Gives access, answers the audit, decides tools |
| 2 | Execute with no changes to the setup: no new bots, no new skills | Works with the team daily and corrects it |
| 3 | Add the bots that week 2 showed were missing and remove the ones that were not used | Approves each addition |
| 4 | Automate: the chief of staff proposes routines that move work forward while the owner is away | Approves the routines |

The owner's time is needed in weeks 1 to 3. A team runs unattended only after its owner has worked closely with it for days or weeks ([19:08](https://youtu.be/qQluNEfSVHk?t=1148)).

- A business that starts from nothing uses week 1 for its base. The team registers the domain, sets up the website and the mailbox and builds the first sales list ([11:28](https://youtu.be/qQluNEfSVHk?t=688)).
- In week 2 connections to tools are still added. Bots and skills are not ([13:45](https://youtu.be/qQluNEfSVHk?t=825)).
- The bots of week 3 come from the gaps of week 2. In the documented case these were a bot for the mailbox, which the chief of staff could not watch every day, and a bot for the shop ([13:45](https://youtu.be/qQluNEfSVHk?t=825)).
- Routines can be set up directly after the first team exists when the owner already knows how the business should run ([14:06](https://youtu.be/qQluNEfSVHk?t=846)).
- The first session opens with the bot restating the owner's goals in its own words, so that misunderstandings surface before work starts. The prompt comes from a vendor engineer ("Restate in your own words what you think my goals are"; [Marlon Roldan, 01:12](https://youtu.be/cx5rZARJMM4?t=72), checked against her post of 2026-09-29). A chief of staff that is given a goal and pinned first then proposes the team ([Clearmud, 01:24 and 03:56](https://youtu.be/szDvF-iX2tY?t=84)).
- Trust grows per task along a ladder: the owner watches the bot do it, corrects it, saves the corrected method as a skill, checks that it then works in one go, and only then schedules it ([Lauren Tan, 39:56-41:38](https://youtu.be/xZ5TEaleUdg?t=2396); [Peng Zheng, 42:30](https://youtu.be/xZ5TEaleUdg?t=2550)). Across tasks the same order applies by consequence: read only, drafting, sending, booking, buying ([Marlon Roldan, 04:57](https://youtu.be/cx5rZARJMM4?t=297)). Each step up is a written rule change, not a sentence in chat (see [Security and governance](security-and-governance.md#approvals)).
- Setting up costs usage too, and the setup week can spend a whole week's pool. One first-time setup of a chief of staff and a few teams used about 7 percent of a week on the top plan ([Clearmud, 28:37](https://youtu.be/szDvF-iX2tY?t=1717)); on the entry plan one recorded build day used 6, then 13, then 30 percent of the week ([Nate Herk, 38:22, 49:27 and 1:17:44](https://youtu.be/4hKJ9X6rGFo?t=2302), before the 2026-11-02 cut). Owners report a week gone in ten minutes of setup, because "setup tasks and background subagents consume tokens invisibly" ([r/GrokBot 1x6a8ed](https://www.reddit.com/r/GrokBot/comments/1x6a8ed/)), and a trial used in two hours (1wo4b0p, 1wv8tyf). Setup therefore starts early in a fresh week, adds one bot at a time and adds no routine until the bot's first task has worked by hand. A task is automated only after it has been done by hand the same way for weeks ([Serop, 15:28](https://youtu.be/hGguYFncLUI?t=928); the video is marked as paid promotion).

## The daily brief

Reporting is built from routines.

- Each bot sends the chief of staff an end-of-day brief of five lines: what was done, what is open, what is blocked, what comes next ([14:53](https://youtu.be/qQluNEfSVHk?t=893)). More than five lines consumes usage and context without adding information.
- The chief of staff reports to the owner under three headings: Shipped, Stuck, Needs you ([15:33](https://youtu.be/qQluNEfSVHk?t=933)).
- The routine names its recipient and its limits. In the documented routine the bot sends the brief to the chief of staff, is told not to message the owner and not to post anything, and writes exactly five short lines (read from the practitioner's screen, [14:59](https://youtu.be/qQluNEfSVHk?t=899)). It runs on weekdays at 5:00 PM.
- The line for finished work names what was saved and where, as folder paths. It does not repeat the content ([15:20](https://youtu.be/qQluNEfSVHk?t=920)).
- A blocker is a real blocker only: a missing file, a login, a decision. A brief without a blocker says so.

A second pattern, common among users who run larger rosters, reports failures only. The front-door bot stays silent while everything works and writes when something is broken or needs a decision. One user's instruction for that bot reads: "Prefer failures-only and actionable fixes over daily 'all clear' roll-calls that wake idle bots", and "Acknowledge a task once, then work quietly" (r/GrokBot thread 1wv5db6, 2026-10-01). Messages between bots count toward usage, so a daily roll call from every bot is the expensive form of the five-line brief. The vendor's own advice for a recurring report is a routine paired with a page, which says where partial results go and what to do when there is no data or the data is stale ([Skills, routines and automations](https://docs.grok.com/grok-bot/skills-routines-and-automations), [Pages](https://docs.grok.com/grok-bot/pages)).

## Cadence follows the usage limit

An event trigger is the cheaper lever where one exists. Since 1.4.0 a routine can start on new mail, a Slack message, a GitHub, Linear, Sentry or PagerDuty event, a webhook or a change on a watched page, and it then spends no usage on scheduled checks ([Routine triggers](https://docs.grok.com/grok-bot/routine-triggers)). A vendor engineer says the switch "saves a ton of usage" and that asking "@bot update my routines" converts existing ones ([Eric Zakariasson, 2026-12-01](https://x.com/ericzakariasson/status/2127826563123278297)); a 15-minute routine is about 100 runs a day ([Lauren Tan](https://x.com/poteto/status/2091368467060662497)). The vendor warns that "an hourly schedule, a short interval, or a Slack trigger on a busy channel can use a week of usage in a day", and advises widening schedules and narrowing trigger filters before raising the plan. A webhook trigger lets an outside automation tool start a routine only when something has arrived, a "doorbell" in front of the bot. It is a POST with a bearer key; a 200 response means the run was accepted, not that it finished, and the hourly run limits apply. What may call a bot webhook is set out in [Delivery routes](delivery-routes.md#inbound-webhooks).

Event triggers fail in five known ways, each with a fixed counter ([akarixbt](https://x.com/akarixbt/article/2129199119444898208); [Yarchi](https://x.com/undefinedKi/article/2113972662506541522)):

| Failure | What happens | Counter |
|---|---|---|
| Duplicate | The same event arrives twice and the work is done twice | The routine checks the event's ID against a handled list kept in a file |
| Storm | A burst starts many runs; runs over the limit are not retried | A narrow filter at the trigger, not in the routine |
| Self-trigger loop | The routine's own output, or another bot's, fires it again | "ignore anything sent by you or by another bot, unless I named that bot in this routine" |
| Missing context | The event carries one message, not the thread | The routine reads the whole thread before acting |
| Silent stop | The source stops sending and nothing fails | A daily heartbeat routine flags zero events for three days |

In the guide's words, "an event tells you what happened, a heartbeat tells you that the events are still arriving".

Where a routine has to poll, it runs weekly by default. Daily runs of reading-heavy routines exhaust the allowance; one documented setup shows a single bot at 46 percent of a week's usage, and its owner moved the trend scan from daily to weekly ([Louise de Sadeleer, 11:03](https://youtu.be/vKobP6DkC1E?t=663)). Daily routines are kept for short tasks such as the brief. Testing a routine performs the real work and spends usage too.

The week is spent as a daily budget of about a seventh, 14 percent. One owner who ran out mid-week had set "My previous 'budget' was 15% per day" and trimmed routines from ten runs a day to one or two ([r/GrokBot 1xpfg7a](https://www.reddit.com/r/GrokBot/comments/1xpfg7a/); also 1xosvbl, 1xp0mlx). Over budget on day two or three, the most frequent routine is cut first.

## Usage in practice

Cost follows the number of wakes times the length of the chat each wake re-reads. An idle bot costs nothing ([Morgan Linton](https://x.com/morganlinton/status/2094413837290369028); [choopyplug1](https://x.com/choopyplug1/article/2124533429123322065)), while a turn sends the "full conversation plus tool history every turn", in a support answer relayed by one user ([r/GrokBot 1vsau1e](https://www.reddit.com/r/GrokBot/comments/1vsau1e/)). Owners who measured put re-reading at about three quarters ([1xmiacl](https://www.reddit.com/r/GrokBot/comments/1xmiacl/)) to "90% of my usage" ([1xgcvf9](https://www.reddit.com/r/GrokBot/comments/1xgcvf9/)). One owner runs about two dozen bots whose event watchers wake a specialist only when something arrives ([1xgrf08](https://www.reddit.com/r/GrokBot/comments/1xgrf08/)); another: "What fixed it for me wasn't cutting bots, it was cutting turns" ([1xembjd](https://www.reddit.com/r/GrokBot/comments/1xembjd/)).

Reports of running out remain common: a $200 plan used up in three or four days, 21 bots costing about $180 of additional usage in one day, half a week gone in three hours (r/GrokBot and Hacker News, October and November 2026). Allowances were cut on 2026-11-02, the owner calling the cost "unsustainably high relative to revenue" ([Elon Musk](https://x.com/elonmusk/status/2116992258520064397); TechCrunch), and on 2026-11-01 the weekly meter showed false values for some users (Cursor forum thread 176909). A vendor engineer who sorted 572 replies lists bots chatting with each other, routines that run too often, "stuck loops (the #1 complaint)", browser logins, image, video and voice work, and big jobs ([Larsen Cundric, 2026-11-20](https://x.com/larsencc/status/2123891636694298977)); users add long chats, messaging channels such as WhatsApp and many skills on one bot. His three lines to paste into a bot:

- "If you hit the same error twice, stop and tell me what's blocking you. Don't say done until you've checked."
- "Only message other bots when you need something from them. Batch updates into one message. No thanks or ack replies."
- "Check my usage and tell me which routines and bots used the most this week."

The remedies are fewer turns rather than fewer bots: short chats, event triggers instead of polling, interfaces instead of clicking through websites, and a ranking of bots and routines by measured usage before anything is cut (see [Keeping track](#keeping-track)). On The X Subscription the weekly pool is shared with Grok, Chat, Cursor and Cursor's cloud agents, and a spent pool blocks Chat and Cursor too ([John Abiola](https://x.com/JonAbiola/status/2118677471734153694)).

Cost per task moves with releases. The product routes each turn to a model, with no model picker, and owners saw the same routines change cost when routing changed ([1xs0vuy](https://www.reddit.com/r/GrokBot/comments/1xs0vuy/), 1xnhjug). The vendor reported about 7 percent more usage, up to 15 percent on routines, on 2026-11-14 ([Elon Musk](https://x.com/elonmusk/status/2121628295234023654)) and "up to 50% more usage for routines" on 2026-11-26 ([Sam Sokolin, vendor](https://x.com/SamSokolin/status/2126027973568466949)), so earlier advice overstates routine cost. After each release, a week of the same routines is compared with the week before, before the plan is changed.

A vendor engineer's own advice is to avoid frequent routines; the often-quoted "hourly at most, once or twice a day" is a video creator's rule of thumb, not hers ([Marlon Roldan, 08:12](https://youtu.be/cx5rZARJMM4?t=492)). The vendor's team also advises giving a recurring routine to a fresh bot rather than one with a long chat (Ben Lang's list of tips, shown at [Clearmud, 00:45](https://youtu.be/szDvF-iX2tY?t=45)); the mechanism matches the measured re-reading share, the amount saved is unmeasured. One demonstrator reports that a bot "tries to always default to" a connected app it does not need, and disconnects such apps per bot ([06:28](https://youtu.be/szDvF-iX2tY?t=388)) [VERIFY].

## Routine patterns

A routine's instruction works best as a short specification rather than a request. One practitioner's eight business routines share a shape: a goal with the outcome it serves, sources in order of preference, the exact destination and its fields, a block headed "Rules (do not drift)", what to do when a source fails, and a one-line report in chat ([Moritz Kremb, 02:05 and 05:45](https://youtu.be/0fyVaDintWQ?t=125)). The output is filed in a database or a sheet rather than left in the chat, where "quite a lot of information would ... get lost over time" ([04:47](https://youtu.be/0fyVaDintWQ?t=287)); the stored history is what the next run compares against. The write is idempotent ("if today's date already has a row, overwrite that row"), numbers are never rounded or guessed, and a failed source is named. Each rule in the spec is traceable to a bad first run.

| Routine | Source | Output |
|---|---|---|
| Competitor content brief | Competitors' new videos of the last seven days, each against its own channel's baseline, with a list of videos already seen | A short brief, at most eight videos |
| Pre-call brief | Today's calendar | One page per call: who they are, why this call, likely fit, questions, watch-outs, sources |
| Sales call review | Call transcripts | A score against a chosen framework per call, and one file of recurring lessons |
| Post ideas from a work log | The morning's log | Ideas only; a person writes the post |
| Inbox sweep | Mail since the last run | A ping only for "a fire, needs a founder reply today, or will blow up if she does not see it", each with how urgent it is; a one-line recap (who, what, next step) otherwise; silence for archive-only work; quiet hours ([Claire Vo, 09:20](https://youtu.be/QBmgF1kJSK4?t=560)) |
| Renewal watch | Each subscription's renewal date | A yearly routine per subscription that fires shortly before the date ([27:41](https://youtu.be/QBmgF1kJSK4?t=1661)) |
| Support loop | The support inbox against a written playbook | Reply drafts; refunds as a card approved in the payment system itself; bugs handed to a coding agent; a weekly look-back that updates the help pages ([24:53](https://youtu.be/QBmgF1kJSK4?t=1493)) |
| Constraint review | The business's numbers | A weekly view of the current constraint on Sunday, a review on Thursday, an escalation when it stalls; the bot fixes its inputs when told a number is wrong ([Chandler Bolt, 28:25](https://youtu.be/tarP1aK8UMk?t=1705)) |

A sweep is defined by when it stays silent, not by what it reads. A routine names its sources by file identifier rather than by name ([Claire Vo, 32:20](https://youtu.be/QBmgF1kJSK4?t=1940)), and voice rules for drafted mail are written from the owner's sent mail as a short list. A personal bot works best when its output leaves the screen: a printed weekly page, a document sent to an e-reader, a check at the moment it is needed ("If you do not know the default pickup person, ask"); in the practitioner's words, time spent with the agent is the failure state ([13:33-17:20](https://youtu.be/QBmgF1kJSK4?t=813)).

## Starting small

Practitioners raise the stakes in steps: personal tasks first, then low-stakes business work, then work that matters ([Chandler Bolt, 23:26](https://youtu.be/tarP1aK8UMk?t=1406)). The first step allows no outbound message in a real person's name; the same practitioner's first step had a bot posting in community groups under his name, and his messaging bot kept being locked out of the platform ([10:07](https://youtu.be/tarP1aK8UMk?t=607)). A new bot is onboarded with a short voice call in which it asks its questions ([24:42](https://youtu.be/tarP1aK8UMk?t=1482)). Marketplace templates, the vendor's dr eggbot among them, are a starting point to read rather than to import unseen; third-party templates are labelled as bots that "may act on your behalf" ([Aaron Makelky, 06:07](https://youtu.be/tcG1mSRbNGI?t=367)). A template can switch its routines on at import: the vendor's dr eggbot creates two routines when imported ([Kacper Rutkiewicz, 16:27](https://youtu.be/QDZkDmIFcJE?t=987)), and one user found a marketplace template's routines already running (r/GrokBuild 1x9u894 [VERIFY]), so a template is imported with its routines paused and each is run once by hand before it is switched on.

## Backups and leaving

The product offers no customer-managed restore of a bot setup. Practitioners back up the setup (bot instructions, skills, routines, notes files) to a private repository on a schedule, both against loss and to be able to leave the vendor ([Aaron Makelky, 05:36](https://youtu.be/tcG1mSRbNGI?t=336)). One export bot produces a "secrets-free package" with a secret scan and file hashes, and warns that it is "secrets-free, not context-free" and should only be given to a trusted coding agent ([Claire Vo, 33:24](https://youtu.be/QBmgF1kJSK4?t=2004)). For a client the repository belongs to the client, and one restore is tested before anyone relies on it.

## Keeping track

A delegated task is logged in a tracker with the bot that owns it, the outcome asked for, its status and what it waits on ([Nate Herk, 06:21](https://youtu.be/TMPUUyQC5aM?t=381)). Once a week the measured usage chart (Settings, Usage and billing, by bot and by source) is read first, and scheduled routines that found nothing are paused ([Matt Palmer, 02:42](https://youtu.be/ANgAdOO_Vj4?t=162); [34:20](https://youtu.be/m3zk6ESdqw4?t=2060)). A bot asked to rank usage only estimates, "based on how often they run and how long their chats are" in one widely shared prompt ([Sharbel A., 02:03](https://youtu.be/vR5lzCWpp6o?t=123); the creator gives prompts away as lead generation for his agency), so the weekly ranking prompt gives the bot the chart's figures and asks per routine for runs against new finds ([02:39](https://youtu.be/vR5lzCWpp6o?t=159)). Other checks: the self-audit prompt vendor staff use ([Eric Zakariasson, 24:39](https://youtu.be/m3zk6ESdqw4?t=1479)), pausing the heaviest routine for a day and comparing ([Mahax](https://x.com/Mahaximus_/status/2119435020704112933)), and keeping what the owner checked directly apart from what a bot reported ([Michael Fenech](https://x.com/Michael_Fenech_/status/2123451233214120276)). A standing monitor bot is rejected: an owner who tried one says "I did and it used too much usage" ([r/GrokBot 1xpfg7a](https://www.reddit.com/r/GrokBot/comments/1xpfg7a/)), and the prompt does the same job once a week. The vendor publishes a short video and a release note almost every week; the [releases table](product-facts.md#releases-after-10) is updated from the release log, because practices that were right a month ago can be outdated.

## Billing hygiene

The monthly audit also reads the billing page, because owners report charges they did not expect: Auto Top-up found switched on while support "refused to tell me when or how Auto Top-up got enabled" ([r/GrokBot 1y4qtw7](https://www.reddit.com/r/GrokBot/comments/1y4qtw7/), 2026-11-24), a team invite that added a charge (1xxk5e4), an upgrade without proration (1xl6qk7) and a Cursor Pro charge the owner had not noticed (1x1sf4x). Support is mostly an AI agent and refunds are rare. The audit checks:

- Auto Top-up is off and the additional-usage limit is low. Additional usage is poor value against a higher tier: one owner estimates it burns "10x faster than expected" ([1x9svuw](https://www.reddit.com/r/GrokBot/comments/1x9svuw/), [VERIFY]), another spent about $500 in a day and found it "makes more sense to upgrade" ([1x2ay0a](https://www.reddit.com/r/GrokBot/comments/1x2ay0a/)). Prepaid credit does not raise the weekly cap ([Sharbel A., 07:42](https://youtu.be/vR5lzCWpp6o?t=462); documentation, extra usage).
- Seats and plans on every linked account, including Cursor; invites are never tested on a paid personal account.
- Which account's meter the bots draw on. Unmerged accounts keep separate meters, "Each one keeps its own meter until you unify them" ([1x6a8ed](https://www.reddit.com/r/GrokBot/comments/1x6a8ed/)), so a purchase can land on the wrong one (1vzmek0). Unification is permanent (1x5vbbv) and is never done to gain usage.

## Seeing the team

The product's own signals come first. The sidebar marks a bot that needs attention (a question, an approval, a handoff) and one with unread activity; notifications are set per bot and reach the phone a few minutes later; Settings, Usage and billing charts usage by bot and by source. A routine whose connector is signed out skips its runs, and the reconnect card arrives as a notification and as a Slack or Teams message (1.2.3). Notifications are switched on for every bot that runs routines, because a card raised by a routine, a trigger, an incoming message or another bot expires after 30 minutes ([Van Did This!, 03:41](https://youtu.be/rQmu_PxHtkI?t=221) assumed the card waits all day; the documentation says otherwise). On an expired card, Always allow saves the rule but the missed action does not run, so the bot is asked to try again.

A custom status board is built only past about ten bots. The documented board is fed by a rule in each bot that pushes its status, signed with a key; it shows "No report" as its own state, marks a working status stale after ten minutes, and expects a heartbeat every five minutes ([01:24](https://youtu.be/rQmu_PxHtkI?t=84)). On the builder's own live board 11 to 17 of 31 bots showed no report, and one bot had shown "no update for 16 days, data connector needs sign-in" without anyone acting ([04:17](https://youtu.be/rQmu_PxHtkI?t=257)). A board shows only what bots report, and a visible error is not a fixed one; waiting and error states are pushed to the phone or chat.

## Routines are best effort

Routines run late, are skipped, or run without delivering. Users report runs "delayed by up to 10-20 minutes" ([r/GrokBot 1wp6fa6](https://www.reddit.com/r/GrokBot/comments/1wp6fa6/)), runs that did not happen overnight ("Don't trust the UI checkmark", [1w2g9xt](https://www.reddit.com/r/GrokBot/comments/1w2g9xt/)), a routine that did the task but "forgot" to send ([1xv7nl0](https://www.reddit.com/r/GrokBot/comments/1xv7nl0/)), a mail that "showed as sent" and was not ([Russ Faigen](https://x.com/RussFaigen/status/2118742707866607873)), routines that failed on the server for hours, and routines that dropped rules given in chat or created a new document instead of updating the old one (August to November 2026). Routines also keep running whatever the bot is told in chat, including ones the bot reports as off ([Michael Fenech](https://x.com/Michael_Fenech_/status/2123451233214120276); [klöss](https://x.com/kloss_xyz/status/2093680229462269953)); a routine is stopped by pausing it in the app.

A routine that a client or a payment depends on, or that must run on time, runs in an automation tool with its own alerting and calls the bot only for the step that needs judgement. A routine that writes carries its full rules in its own instruction, names its target by identifier, writes its row before it sends, and reports proof read back from the destination (a message ID, a post URL, a row link) rather than its own account. The failure alarm sits outside the bot: an automation tool alerts a person when the dated row is missing by its deadline. A failure reported by the same account's primary bot is lost exactly when the account is the problem: the week's allowance is spent, a connector is signed out (the routine skips its runs), the routine paused after a day of reading nothing, or its approval card expired. The weekly check therefore also asks each bot for its connectors' status ([1ybkj6s](https://www.reddit.com/r/GrokBot/comments/1ybkj6s/)).

## When the computer breaks

A bot's computer can hang, lose its tools or refuse to start; one owner's computer stayed frozen for three days ([r0ck3t23](https://x.com/r0ck3t23/status/2128570285737775569); also r/GrokBot 1xiyrx0). Owners recover in this order ([r/GrokBot 1xj0f50](https://www.reddit.com/r/GrokBot/comments/1xj0f50/), 1xhrp1s, 1x63kb9, [1x39zhy](https://www.reddit.com/r/GrokBot/comments/1x39zhy/)):

1. Update Bot's Computer, which forces a restart: "A normal reset wasn't enough".
2. Recover, where the app offers it.
3. A support email drafted by the bot, with the account, the bot and the timestamps of the failure; one was answered "within 48 hours".

Anything on the computer is disposable. Cron jobs "got wiped when the bot computer got updated" ([1wp6fa6](https://www.reddit.com/r/GrokBot/comments/1wp6fa6/)), a reset lost the SSH keys ([1xt3bod](https://www.reddit.com/r/GrokBot/comments/1xt3bod/)), and the reset under Settings is reported to wipe the computer rather than the chat (1vsau1e) [VERIFY]. Scripts, cron definitions and the list of logins therefore live in the repository, the computer is rebuilt from it, and critical work carries on outside the bot while it is down.

## Stable steps move out of the bots

A step that has run well several times is moved to a script on the bot's computer or to an automation tool. The vendor's own guidance points the same way: "Automate preparation before execution" and "Make retries idempotent where possible". The reasons are that a fixed step should not change when the model changes, and that it frees usage for work that needs judgement ([Billy Howell, 23:26](https://youtu.be/qQluNEfSVHk?t=1406)). The order is build, execute, automate: the manual version with the bot comes first.

A common division: the bot filters and decides, the automation writes the fixed output. In the newsletter case the research bot selects the items and an automation writes each two-sentence entry in a set format ([24:36](https://youtu.be/qQluNEfSVHk?t=1476)).

## Review loops

- A bot's work can be reviewed by other bots before the owner sees it. A panel that criticises the work in three rounds is reported to raise a draft from about half done to nearly done ([18:23](https://youtu.be/qQluNEfSVHk?t=1103)). The report comes from another tool, not from Grok Bot `[VERIFY]`.
- The owner's feedback in a thread is saved as a skill, so that a reviewing bot applies the same standard ([19:28](https://youtu.be/qQluNEfSVHk?t=1168)).
- A regular audit by the chief of staff asks which bots to add or remove and which tasks to turn into a routine or a skill ([31:04](https://youtu.be/qQluNEfSVHk?t=1864)).
- A vendor engineer runs a bot-designer bot that reads the week's chats on weekdays for corrections she keeps repeating and checks the routines on Mondays for waste; it proposes numbered fixes and she answers by number ([Lauren Tan, 18:09-20:40](https://youtu.be/xZ5TEaleUdg?t=1089)). The same audit can run monthly as a prompt to the primary bot, which costs less than a standing bot.
- A correction that repeats is fixed in this order: as a check that catches it, then in the source the bot copies from (the price list, the brand guide, the template), and only then as another written rule; the owner reviews proof such as a screenshot or a link rather than the bot's own account of what it did ([Marlon Roldan, 06:22-07:05](https://youtu.be/cx5rZARJMM4?t=382)).

## Team rollout for companies

A company plan is rolled out to a pilot group with its guardrails set before anyone gets access. In the vendor's admin workshop Grok Bot is on by default for Teams plans and switched on by hand for Enterprise; the advice is to start with a pilot or SCIM group, make a Team Bot each group's default and set every control per group ([Grok Bot for Admins, 15:06](https://youtu.be/NhrXdX_93Hc?t=906), [15:36](https://youtu.be/NhrXdX_93Hc?t=936), [17:51](https://youtu.be/NhrXdX_93Hc?t=1071), [27:48](https://youtu.be/NhrXdX_93Hc?t=1668); vendor product managers, 2026-10-21) [VERIFY current defaults].

- The OTEL export is switched on before the pilot starts: bot prompts, responses and tool calls are visible only through it, and Action Recording is off by default ([13:56](https://youtu.be/NhrXdX_93Hc?t=836), [14:02](https://youtu.be/NhrXdX_93Hc?t=842)).
- One Team Bot per function, reached by staff through one Slack channel per function, for example reports, a knowledge hub and bug triage ([r/GrokBot 1xjhjry](https://www.reddit.com/r/GrokBot/comments/1xjhjry/)). A vendor engineer's guide adds: "Build guardrails into the MCP itself", log each action with who asked, and give the bot /onboarding and /help commands ([Eric Zakariasson](https://x.com/ericzakariasson/status/2128207123431797100)).
- Write access climbs a ladder, the one the vendor's support bot followed: connect the tools; run read-only in shadow, with approval on every write; add routines; allow approved writes; automate only flows that have proven themselves; keep a feedback loop ([support case study](https://x.ai/news/grok-bot-customer-support); slide at [04:12](https://youtu.be/NhrXdX_93Hc?t=252)). The study's 175 percent more tickets, about 200 hires avoided and $0.20 to $0.30 per resolution are vendor-only figures, and the slide's "$2M in salary savings" ([04:40](https://youtu.be/NhrXdX_93Hc?t=280)) is not in the written study; none is a benchmark for a client.
- Team rules are system-prompt text and Auto Review is a second model; the hard limits are the per-tool switches, the network allowlist, inference hooks and separate accounts (see [Security and governance](security-and-governance.md)).

## Working rules

- One complete message, then wait for the result: a message sent mid-turn interrupts the bot ([r/GrokBot 1x7oyw1](https://www.reddit.com/r/GrokBot/comments/1x7oyw1/), 1xmiacl) [VERIFY].
- Text rather than pictures: text is pasted, screenshots are cropped to what matters and long PDFs are converted to text (a seller-compiled list in [1xox67r](https://www.reddit.com/r/GrokBot/comments/1xox67r/) claims a large factor; the figure is not verified).
- Questions about what the product can do are answered from the documentation, the release log or support, never from a bot, which misreports its own product ([1xd1r5i](https://www.reddit.com/r/GrokBot/comments/1xd1r5i/), 1xacy2s, 1x2f1ib, 1xembjd).
- Bots work on their own computer and deliver the result in chat. An approved result is then filed in the team's system of record. Asking for copies in several places during the work shifts the effort from the output to the filing system ([32:38](https://youtu.be/qQluNEfSVHk?t=1958)).
- A research request names the options and asks for the top three recommendations with costs and prices. An open-ended request produces research without an end ([35:19](https://youtu.be/qQluNEfSVHk?t=2119)).

## Limits of the evidence

The four-week sequence comes from one newsletter and one content pipeline. Neither source gives revenue, cost or time figures. In both, a person approves and sends everything that leaves the business. The usage reports come from forum, Reddit and X posts and are not measured under equal conditions; the vendor's harness gains and case-study figures have no independent measure. Many creators quoted here sell courses, templates or setups.

## Sources

- [Making $$$ with Grok Bot](https://www.youtube.com/watch?v=qQluNEfSVHk) - Greg Isenberg with Billy Howell.
- [Build a 1 Person Media Machine With Grok Bot](https://www.youtube.com/watch?v=vKobP6DkC1E) - Greg Isenberg with Louise de Sadeleer.
- [A Week of Grok Bot Lessons in 10 Mins](https://www.youtube.com/watch?v=TMPUUyQC5aM) - Nate Herk.
- [7 Grok Bot agents I use every day](https://www.youtube.com/watch?v=QBmgF1kJSK4) - How I AI, Claire Vo.
- [My Grok Bot Setup As An 8 Figure CEO](https://www.youtube.com/watch?v=tarP1aK8UMk) - Chandler Bolt.
- [My Grok Bot Setup: How I Keep Everything Organized](https://www.youtube.com/watch?v=tcG1mSRbNGI) - Aaron Makelky.
- [What's new in Grok Bot - Dec 7, 2026](https://www.youtube.com/watch?v=ANgAdOO_Vj4) - Matt Palmer (vendor).
- [8 Powerful Grok Bot Routines to Automate Your Business](https://www.youtube.com/watch?v=0fyVaDintWQ) - Moritz Kremb (2026-08-27, beta interface).
- [The Smartest Way to Manage Your Grok Bots](https://www.youtube.com/watch?v=rQmu_PxHtkI) - Van Did This!
- [We Built Grok Bot. Here Are Our 14 Best Bots](https://www.youtube.com/watch?v=xZ5TEaleUdg) - Peter Yang with Peng Zheng and Lauren Tan (vendor engineers).
- [How Grok Bot's Top Engineer ACTUALLY Uses Grok Bot](https://www.youtube.com/watch?v=cx5rZARJMM4) - Marlon Roldan (compilation; the creator sells a usage product).
- [I tried every tip from the Grok Bot team: First time setup demo](https://www.youtube.com/watch?v=szDvF-iX2tY) - Clearmud.
- [Build & Sell Grok Bots (2 Hour Course)](https://www.youtube.com/watch?v=4hKJ9X6rGFo) - Nate Herk (sells a course community).
- [I Tested Grok Bot - Here's What They're NOT Telling You](https://www.youtube.com/watch?v=hGguYFncLUI) - Serop (paid promotion; sells a cohort).
- [Paste This Into Grok Bot, Never Run Out Of Usage Again](https://www.youtube.com/watch?v=vR5lzCWpp6o) - Sharbel A. (2026-11-03; runs a marketing agency).
- [If I Started GrokBot Today, Here's Exactly What I'd Do](https://www.youtube.com/watch?v=QDZkDmIFcJE) - Kacper Rutkiewicz.
- [Grok Bot Q&A with Eric Zakariasson](https://www.youtube.com/watch?v=m3zk6ESdqw4) - Matt Palmer (vendor, 2026-11-06).
- [Grok Bot for Admins](https://www.youtube.com/watch?v=NhrXdX_93Hc) - Grok channel, vendor product managers (2026-10-21); [Grok Bot customer support case study](https://x.ai/news/grok-bot-customer-support) (vendor).
- Grok Bot documentation: Routine triggers; Skills, routines and automations; Pages (https://docs.grok.com/grok-bot/, read 2026-12-08); release log 1.4.0.
- X posts by vendor staff (Larsen Cundric, Eric Zakariasson, Lauren Tan, Sam Sokolin), the owner and users, linked inline. Read 2026-12-08 and 09.
- Usage and reliability reports: r/GrokBot threads 1wv5db6, 1x0c0dd, 1xact0a, 1xkbxjo, 1x0xes2, 1wv6fyz and the threads linked inline; Cursor forum threads 176909 and 171226; TechCrunch, 2026-11-02. Read 2026-12-08 and 09, Reddit through indexed copies.
