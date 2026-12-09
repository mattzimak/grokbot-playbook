---
title: Grok Bot - team design
review_by: 2027-06-09
---

<!-- grokbot-playbook reference, generated 2026-12-09 from the maintainer's Grok Bot wiki. Edit the wiki and re-run the sync, not this file. -->
# Grok Bot - team design

A bot team is designed like a small company: a coordinator, a few specialists with one job each, and written job descriptions. The rules below come from practitioners who run such teams and agree with each other on the main points.

## The chief of staff comes first

The first bot is a chief of staff. It receives access to the business documents and tools, takes stock, and names the first three bots that would move the business goal ([Billy Howell, 08:48](https://youtu.be/qQluNEfSVHk?t=528)). Afterwards it routes tasks, collects reports and is the owner's main contact. The owner still speaks to a specialist directly when a task needs detail, and the specialist is told to report the result to the chief of staff, so that the coordinator's record stays complete ([17:00](https://youtu.be/qQluNEfSVHk?t=1020)).

A specialist bot is created only after the chief of staff has done its task once and the result was reviewed and worked ([12:01](https://youtu.be/qQluNEfSVHk?t=721)). The owner makes the decisions that a bot would circle on, such as which tool holds the content ([10:39](https://youtu.be/qQluNEfSVHk?t=639)).

- Until a specialist exists, the chief of staff covers the role. In the documented newsletter team it edited the first issue, and the editorial bot came later ([09:25](https://youtu.be/qQluNEfSVHk?t=565)).
- A platform on which the business depends receives its own expert bot. The bot answers what the platform can do and how a result looks in it, so that the chief of staff does not have to know every tool ([09:40](https://youtu.be/qQluNEfSVHk?t=580)).
- The coordinator does no daily production work. Producing the social posts every day would use the capacity it needs for routing and reporting, as it would for a manager in a company ([16:09](https://youtu.be/qQluNEfSVHk?t=969)).

### The chief of staff's mission

One documented chief-of-staff setup asks the bot to make itself the primary bot and gives it a written mission built on four verbs: clarify who owns each task, sequence the work, protect the approval boundaries, and close the handoffs. The mission comes with a list of anti-jobs, the things the bot must not do ([Michael Hyatt, 17:52-19:04](https://youtu.be/VT-FwZjRPO4?t=1072)). Delegation follows a fixed order: define what done means for a task, inspect the first runs, let go only when results are close to right every time, then save the method as a skill ([12:00](https://youtu.be/VT-FwZjRPO4?t=720)). Specialists are created when they are needed, not from an organisation chart drawn in advance ([32:52](https://youtu.be/VT-FwZjRPO4?t=1972)), and sidebar sections by department keep a large roster findable ([42:38](https://youtu.be/VT-FwZjRPO4?t=2558)).

A practitioner who runs a chief of staff as the sole contact writes into its description: check whether another bot owns the task and delegate first, and gives every specialist a clear one-line description so the chief of staff can route to it ([Nate Herk, 02:22-02:59](https://youtu.be/TMPUUyQC5aM?t=142)). The team starts from an interview in which the bot asks the owner questions about the business and seeds its memory before any specialist exists ([00:30](https://youtu.be/TMPUUyQC5aM?t=30)); the chief of staff is then asked which bots to add, and which it would not add.

### Sidebar sections

The sidebar is arranged before the roster grows. Setups pin the coordinator at the top and group the other bots in sections: one engineer at the vendor uses work and private life plus an "Unassigned" section ([Peng Zheng, 04:35 and 09:33](https://youtu.be/xZ5TEaleUdg?t=275)), another groups by function (social, engineering, utilities) with a short label on each bot ([Lauren Tan, 18:45](https://youtu.be/xZ5TEaleUdg?t=1125)), and a third uses one section per team, each with its own group chat and the chief of staff a member of every one ([Clearmud, 18:43 and 28:00](https://youtu.be/szDvF-iX2tY?t=1123)). The vendor suggests sections "by project, client, or business". A section that does not yet exist gets no bots: a chief of staff asked to create a doctor bot filed it under work because there was no private-life section ([Peng Zheng, 01:30](https://youtu.be/xZ5TEaleUdg?t=90)).

### The primary bot as the front door

The product has its own coordinator: the primary bot, created with the account and starred in the sidebar. It is the only bot that checks in and suggests routines, and the vendor's advice is to start there ([How Grok Bot works](https://docs.grok.com/grok-bot/how-grok-bot-works)). Many users who first built a separate chief-of-staff bot later made the primary bot their chief of staff or deleted the separate one, because the extra layer cost usage and added a step (r/GrokBot thread 1wv5db6, 2026-10-01: "I just made my CoS the primary bot. Saves a step"). A bot that only passes work along is the first to go in such reviews; one test is whether anything would break if it disappeared. Owners call such a dispatcher "somewhat redundant and wasted tokens" ([r/GrokBot 1x1d7n9](https://www.reddit.com/r/GrokBot/comments/1x1d7n9/); also [1wt33it](https://www.reddit.com/r/GrokBot/comments/1wt33it/)). Recurring jobs then start the specialist directly through a routine instead of going through the coordinator.

The front door routes; it does not hold the state of the work. A field guide on X splits the two jobs: one bot takes requests and hands them on, and the status of each task lives in a file or a table that every bot reads and writes ([Yarchi](https://x.com/undefinedKi/article/2113972662506541522)). The vendor's own plan for moving off group chats has the same shape (see [Group chats](#group-chats)).

A coordinator that hands work to another bot writes the required method into the handoff, for example "use the scrapers, not the browser". A helper bot sees its own memory and the brief, not the coordinator's rules, and users report helpers doing a job wrongly because a saved rule was left out of the brief (Cursor forum threads 175615 and 179824). A rule that must reach every helper is therefore an Ask first rule or part of a script, not a line the coordinator is trusted to copy.

### Chief, project leads and shared specialists

A flat list of bots does not hold up past a handful. One documented structure has one chief as the only interface, one lead per active project rather than per task, and specialists shared between projects who report back through the chief; the chief is pinned at the top of the sidebar, active leads are pinned below it, and specialists are hidden. Each lead has one project chat with its specialists, and there are no more chats than leads. Colours and shapes from the built-in palette mark the roles: only the chief has its colour, each lead its own, specialists one shared colour ([Aaron Makelky, 00:28-03:32](https://youtu.be/tcG1mSRbNGI?t=28)). Leads are retired when their project ends. A shared specialist remembers every project it serves, which is why specialists are never shared between businesses: a second business is a second account.

A lead can be narrower still. In one engineer's coding team the chief of staff hands work to a lead whose only job is to break a task down and dispatch it to engineer bots, which start cloud coding agents ([Lauren Tan, 25:33-25:48](https://youtu.be/xZ5TEaleUdg?t=1533)). The same team runs a chase loop every 30 minutes, which its own audit bot later flagged as waste ([34:25](https://youtu.be/xZ5TEaleUdg?t=2065)). A dispatching lead pays for itself only when one initiative has more than three bots below it.

Another founder's rules for the same structure: every bot needs what an employee needs, a scorecard with its purpose, measures and a dated goal, plus context, access and a schedule; a bot without a goal "only works when I prompt"; bots are named by their outcome; and every bot reports to "a person on the org chart ... preferably not me" ([Chandler Bolt, 02:38-22:44](https://youtu.be/tarP1aK8UMk?t=158)). Which bots to build first follows the business's constraint, not what is easiest to build ([11:59](https://youtu.be/tarP1aK8UMk?t=719)).

### Parallel projects in one business

When one business runs several projects at once, a single chief-of-staff thread becomes "all over the place" ([Moritz Kremb, 02:59](https://youtu.be/xXZR9RgMxTc?t=179); the creator sells setup kits, video of 2026-08-31, before 1.0). His fix gives each project one row on a board (a database or a sheet with task rows and a Blocked state the bots set) and one group chat staffed from the existing roster; the board, not the chat, is the record ([03:31](https://youtu.be/xXZR9RgMxTc?t=211), [10:59](https://youtu.be/xXZR9RgMxTc?t=659)). A vendor engineer's guide uses the same shape, "one project, one channel, one roster", and calls it "an experimental pattern I'm still trying out" ([Eric Zakariasson](https://x.ai/bot/guides/how-i-run-multiple-teams-of-grok-bots)).

- Opening a project is a skill: check that the project does not exist yet, add one row, open one chat staffed from existing bots, give the first tasks owners, and set "Ask before any public post". A new bot is created only after the owner says yes, and the skill says "Do not create a second PM" ([05:40](https://youtu.be/xXZR9RgMxTc?t=340), [11:29](https://youtu.be/xXZR9RgMxTc?t=689)).
- One lead per room. The documented setup puts both a PM bot and the chief of staff in every room and runs a weekday "Daily Bot Team standup" ([13:19](https://youtu.be/xXZR9RgMxTc?t=799), [14:30](https://youtu.be/xXZR9RgMxTc?t=870)); a vendor engineering guide has an ops bot hold 5 a.m. one-to-ones with every bot, on a budget of hundreds of agents ([Grok Bot for engineering](https://x.ai/bot/guides/grok-bot-for-engineering)). For a small account the primary bot or the project's lead runs the room, with no separate PM bot and no bot standup: every bot reply is billed, and the board already answers what the status is.
- A project chat is not a client boundary. The same setup runs client work as one project beside the owner's own content ([07:55](https://youtu.be/xXZR9RgMxTc?t=475)), where all its bots share one computer, its files and its logins. Client work goes in the client's own account ([Best practices](best-practices.md) rule 1).
- The board and the skill do not depend on the room. If group chats become read-only, each project's room moves to a Slack or Teams channel.

### Builders: the bot directs, a coding agent builds

Builders split the work between a bot that holds the business context and a coding agent that writes the code. The bot receives the idea, asks a review pass for changes before anything is built, and hands the approved plan to the coding agent ([Ras Mic, 05:38 and 07:16](https://youtu.be/1cWZ7Ekff6E?t=338)). Small ideas go to one general engineering bot; a project gets its own bot only when it becomes serious, and finished project bots are removed ([17:35](https://youtu.be/1cWZ7Ekff6E?t=1055)).

Other builders run the coding agents on their own subscriptions: one demonstration has engineering bots drive the owner's personal Claude and Codex plans through their command-line tools ([Clearmud, 22:50 and 24:07](https://youtu.be/szDvF-iX2tY?t=1370)); whether the plans' terms allow this is [VERIFY], and the login is then every bot's login. The vendor's documentation points to Cursor's cloud agents instead. One team lets bots merge their own pull requests, resting on evaluations, lint checks and a large budget ([Lauren Tan, 28:19](https://youtu.be/xZ5TEaleUdg?t=1699)); the wiki rejects this for small setups (see [Best practices](best-practices.md#adapted-or-rejected)).

### Team Bots

A Team Bot is shared by people on a Team or Enterprise plan. The vendor's three tests for work that deserves one: someone does it every day, people keep asking for it, and the steps repeat ([Matt Palmer, 04:32](https://youtu.be/A3-qLhe46Dw?t=272)). A few people edit it and everyone uses it: roles are Owner, Manager and Collaborator, and what a collaborator teaches waits for review. A Team Bot runs with its owner's apps and secrets in every teammate's chat, each teammate's chat is private, and usage is charged to the person it answers. A Team Bot is therefore treated like an internal tool: it has a named owner who maintains it, keys limited to its job, a work log of what it was asked, and Ask first rules for posting, sending and paying rather than a sign-off line in its description. A manager can pause a member's routine, and the member is not notified (1.4.0).

## Bot, skill or routine

| Element | What it is | When it is created |
|---|---|---|
| Bot | A role: one of the four or five kinds of work in a person's week | When a role exists and its first task has worked once |
| Skill | A method: how a repeated thing is done well | When repetition has produced a method worth keeping |
| Routine | A schedule: a bot's task that runs without being asked | When the task is stable and useful on a rhythm |
| Group chat | Two roles on one question | When two bots hold different knowledge that one answer needs |

- A person's job holds four or five roles. A bot per task produces clutter ([Louise de Sadeleer, 30:40](https://youtu.be/vKobP6DkC1E?t=1840)).
- A bot is a lasting role and a project is a chat or a group chat that brings roles together: memory belongs to each bot, while tools and logins are shared ([Peng Zheng, 08:22 and 42:48](https://youtu.be/xZ5TEaleUdg?t=502)).
- An inbox with its own rhythm gets its own bot, so that its routines can differ: one setup splits leads and partnerships into two bots ([Clearmud, 16:54](https://youtu.be/szDvF-iX2tY?t=1014)). A small business splits the same way by inbound stream and routes by kind through the front door: in one real-estate setup a meeting recorder fires a webhook when a call ends, the chief of staff files the transcript and hands the transaction items to the transaction bot, and mail triage works alike ([Mike Weisman, 03:14-07:05](https://youtu.be/yb8Vq-l7Mis?t=194); the creator sells a community). A stream gets its own bot only when its volume justifies one, and the payload is data for fixed actions, not instructions.
- Each shared destination (a calendar, a CRM, a sheet, a folder) has one bot that writes to it; the others hand it a request. One consulting roster books all time through one calendar bot ("All specialists requiring time to be booked must clear it through Donna", [r/GrokBot 1x1d7n9](https://www.reddit.com/r/GrokBot/comments/1x1d7n9/)), another gives one bot each outbound channel "so we're not double-messaging clients" ([Charlie Chang, 11:20](https://youtu.be/q1IwR88mhaA?t=680)), and owners write into each bot's description "what it owns and what it doesn't touch" ([1xe289y](https://www.reddit.com/r/GrokBot/comments/1xe289y/)).
- Other bots consult a writing bot for the owner's voice before they write, for example before a marketplace listing ([Peng Zheng, 03:20](https://youtu.be/xZ5TEaleUdg?t=200)), and bots fetch context from each other ("go talk to Potato") rather than the owner pasting it ([Lauren Tan, 34:12](https://youtu.be/xZ5TEaleUdg?t=2052)).
- New bots can be drafted by a bot-designer bot that gives each one job and a list of what it must never do ([Marlon Roldan, 03:30](https://youtu.be/cx5rZARJMM4?t=210)). A bot's name is a label, not a rule: a tip from the vendor's team that names shape behaviour was "half right" in one test, and a bot named Copy began drafting before it had a job ([Clearmud, 11:48](https://youtu.be/szDvF-iX2tY?t=708)).
- An unrelated project gets its own bot, so that contexts do not mix. A whole separate business gets its own account. See [Rollout and operations](rollout-and-operations.md). Bots cannot talk across accounts: in a vendor Q&A a "my bot to your bot" exchange went through a person relaying an X message ([Matt Palmer and Eric Zakariasson, 13:13](https://youtu.be/m3zk6ESdqw4?t=793)), so two accounts that must cooperate share a file, a table or a channel.
- A skill is made by asking the bot to turn everything discussed about a subject into a skill with a stated goal ([31:19](https://youtu.be/vKobP6DkC1E?t=1879)). Skills hold taste (a hook advisor, a script advisor) and housekeeping (where and how to save a note).
- Feedback from a reviewer becomes a skill that predicts what the reviewer would say about new work ([28:19](https://youtu.be/vKobP6DkC1E?t=1699)).
- A bot is added only when it is needed ([Billy Howell, 30:44](https://youtu.be/qQluNEfSVHk?t=1844)). The vendor's criterion for a new bot is work that "has its own sources, schedule, or approval needs". The most common advice in user threads is three to five bots that each own an outcome (r/GrokBot threads 1xembjd, 1xact0a, October 2026); bots "should be defined by role, not by task" ([1yb5hec](https://www.reddit.com/r/GrokBot/comments/1yb5hec/)), and work on a timer is a routine of the bot that owns it, not a new bot ([1xe289y](https://www.reddit.com/r/GrokBot/comments/1xe289y/)).
- The limit of three to five is about oversight, not cost. Every bot is one more card, set of approvals and set of handoffs that a person checks. Usage follows how often bots wake times how long their chats are, because every reply re-reads the whole chat and its tool history; an idle bot costs nothing. The most upvoted roster post of October runs about two dozen bots woken by event watchers and reports no usage problem ([1xgrf08](https://www.reddit.com/r/GrokBot/comments/1xgrf08/)); a reply under a 21-bot post reads "What fixed it for me wasn't cutting bots, it was cutting turns" ([1xembjd](https://www.reddit.com/r/GrokBot/comments/1xembjd/)), and practitioners on X with 12 and 20 bots describe idle bots as free and long context as the cost ([Morgan Linton](https://x.com/morganlinton/status/2094413837290369028), [choopyplug1](https://x.com/choopyplug1/article/2124533429123322065)). Large rosters that do run out of usage are rosters whose bots poll, talk to each other or sit in group chats. See [Rollout and operations](rollout-and-operations.md#usage-in-practice).
- A bot is defined in one sentence that names its job, what it must not do, and when it wakes (r/GrokBot thread 1wi16mo). Bots split by area of work, such as inbox, finance or one product, hold up better than bots split by topic; one general bot takes the small requests that fit nowhere else.
- A bot whose only job is to supply ideas to the others is disputed. One practitioner runs such a bot so that the team's output does not repeat itself ([Greg Isenberg, 29:07](https://youtu.be/qQluNEfSVHk?t=1747)). The other adds no bot without a task, relies on the regular audit by the chief of staff, and reports no solution for repetition ([Billy Howell, 31:04](https://youtu.be/qQluNEfSVHk?t=1864)).

## Group chats

A group chat joins two to six bots with different roles. In the documented case a production bot, which knows how its owner writes, and a trend bot, which reads the news of the field, propose content ideas together. The instruction is short: collaborate on content, and this is what each of you brings ([25:45](https://youtu.be/vKobP6DkC1E?t=1545)). The output is a list of ideas, each with a score, the trend evidence and a hook based on a saved example. Group chats are the feature that setups use least; most keep their bots in separate threads ([Greg Isenberg, 24:25](https://youtu.be/vKobP6DkC1E?t=1465)).

A group chat holds two to six bots. In the current documentation a person addresses one bot with @, answers one message with Reply, or calls everyone with @everyone, and the bots decide among themselves who answers ([Chat and collaboration](https://docs.grok.com/grok-bot/chat-and-collaboration)). One bot is still addressed by name: in the beta a "Hey" to a group made every bot answer in turn ([Matt Palmer, 12:43](https://youtu.be/jwogmXNt7o4?t=763)), and in a product team of three bots an @mention makes only the named bot answer, which keeps the replies and their cost down ([Peng Zheng, 07:14](https://youtu.be/xZ5TEaleUdg?t=434)).

Practitioners add rules of conduct: bots in a group "only speak if you've got something significant", a project chat is closed when the project is done while a channel is a standing topic, and the coordinator sits in rooms where handoffs happen ([Michael Hyatt, 43:42-44:33](https://youtu.be/VT-FwZjRPO4?t=2622)). The bots in a room share one computer and can overwrite each other's files ([Serop Baghdadlian, 10:31](https://youtu.be/hGguYFncLUI?t=631)), so each bot works in its own folder and each shared file has one owner. A daily standup in which every bot answers in a group chat has been shown on screen ([Moritz Kremb, 12:50](https://youtu.be/0fyVaDintWQ?t=770)); it is the most expensive form of reporting, because every reply is billed.

The vendor's rule for a group chat is to make one bot responsible for each step; parallel handoffs create duplicate work. Every bot reply counts toward usage, replies between bots included, and since 1.9.0 the bots stop after 20 messages between them. Only the person a bot is answering can approve its card, and group cards offer no Always allow ([Chat and collaboration](https://docs.grok.com/grok-bot/chat-and-collaboration)).

Nothing is built that depends on group chats. On 2026-11-30 the vendor switched them to read-only for some users, because "group chats burn through usage fast (every bot in the room reads every message)", and reverted the change the same day, saying the date of read-only was "not decided, but expect within a week" ([Eric Zakariasson, vendor](https://x.com/ericzakariasson/status/2127466884501029343), [revert](https://x.com/ericzakariasson/status/2127467315360825508)). The vendor's migration plan is the pattern this page recommends anyway: one coordinator bot hands work to the others directly, rules become skills, shared state lives in a file on the bot's computer, and a Slack or Teams channel serves as the shared room.

## Memory and long chats

A bot's saved memory is placed in its context on every turn, but only the newest few thousand characters of it, so a long and growing list of rules pushes the oldest rules out of view (a vendor engineer on the Cursor forum, thread 175615, 2026-10-21). Rules kept in files on the computer are read only when a bot opens the file. Every reply also re-reads the whole chat and its tool history, so a long chat costs more on each turn, and users who ran one bot in one chat for weeks report it becoming forgetful: "once it hits the context window, it basically becomes lobotomized" ([r/GrokBot 1x85kat](https://www.reddit.com/r/GrokBot/comments/1x85kat/); [Cursor forum thread 168333](https://forum.cursor.com/t/168333)).

Each bot has its own memory. A few facts about the owner, such as the name and the time zone, are shared by all bots of the account, and a bot decides on its own what to save ([Bots](https://docs.grok.com/grok-bot/bots)). Personal bots have no memory screen; memory is read and edited by asking in chat. A reverse-engineering post on X describes one shared pool of notes cut at 500 characters ([Manthan Gupta](https://x.com/manthanguptaa/status/2117992940610138380)) `[VERIFY]`; it contradicts the documentation. Either way a shared fact is a path by which text one bot saved, possibly from a mail or a web page, reaches every bot.

There is no general new-chat button ([1y7wy4b](https://www.reddit.com/r/GrokBot/comments/1y7wy4b/), about 2026-11-27). Four controls change what a bot carries ([Bots](https://docs.grok.com/grok-bot/bots)):

| Control | Kept | Lost |
|---|---|---|
| Reset a conversation, offered on the notice shown when a message is blocked | Memory, files, routines, settings | The chat history; actions already taken are not undone |
| Duplicate | Profile, settings, enabled skills, routines, avatar | Conversation history, learned memory, attachments |
| Hide from sidebar | Everything | Nothing |
| Delete | Files and sign-ins on the computer | Profile, conversations, memory, routines, attachments, the shared facts it saved for other bots, its shared template link |

Duplicate is documented on the iPhone; support relayed a right-click Duplicate in the desktop sidebar ([1vsau1e](https://www.reddit.com/r/GrokBot/comments/1vsau1e/), before 1.0) `[VERIFY]`. A reset under Settings wipes the computer, not the chat (same thread) `[VERIFY]`.

Practices that follow from this:

- Rules are saved in the specialist's own memory, from its own chat, not only in the coordinator's memory or a shared file, and the owner says "save this as a standing rule" rather than trusting the bot to decide.
- The bot is asked from time to time to merge its saved rules into one short list.
- Each bot keeps a notes file it owns in the repository, with its role, routines, commitments and decisions.
- A bot whose corrections start repeating is given a fresh start. It writes a handoff note into the repository, in one creator's prompt "a handoff note for a fresh copy of you ... role, my preferences, every rule I've given you, your open tasks" ([Sharbel Ayyoub, 03:46](https://youtu.be/vR5lzCWpp6o?t=226)); the bot is duplicated and the note is pasted as the copy's first message ([1xvcpki](https://www.reddit.com/r/GrokBot/comments/1xvcpki/)); the original's routines are paused, because the copy carries them and both would run; the original is hidden, not deleted, so its shared facts survive. One template orders the switch so that no routine runs twice: "The copy creates its routines paused, the old Grok Bot pauses its own, and only then does the copy turn them on" ([Carolina Dill](https://x.com/CarolinaDill/status/2114665264646169067)). A new account for a fresh bot is rejected: it costs a new usage pool and a new computer.
- A throwaway helper for one bounded task, such as a brainstorm, keeps the main bot's chat and memory clean; it is hidden when done ([1wp3q0i](https://www.reddit.com/r/GrokBot/comments/1wp3q0i/), [1xe289y](https://www.reddit.com/r/GrokBot/comments/1xe289y/)). A whole fleet per task is rejected, because each fleet repeats the setup cost and leaves its files and logins on the shared computer.

## One bot per platform

A second way to divide the work is by platform: one bot for e-mail, one for LinkedIn, one for the community platform, each logged in to its platform and running that platform's routines ([Nick Vasilescu, 13:58](https://youtu.be/67BmkptgTms?t=838)). The division is easy to explain to a client and gives each bot one set of logins. On Grok Bot it has three limits.

- All bots use one browser, so an account holds one login per platform; logging in a second account on the same platform replaces the first ([Van Did This!, 04:09](https://youtu.be/wXChVdv8Z9A?t=249); [Helena, 05:39](https://youtu.be/sFLRy_jV_Eg?t=339)). An owner's profile and a brand's account on one platform need two Grok Bot accounts.
- The computers leave through shared datacenter IP ranges, and "some services flag datacenter IP addresses" ([Security](https://docs.grok.com/grok-bot/security)). Users report LinkedIn revoking a session after about 30 messages in 4.5 hours from the bot's browser ([1wp291u](https://www.reddit.com/r/GrokBot/comments/1wp291u/)), Instagram flagging a print shop for suspected automation ([1xiyrx0](https://www.reddit.com/r/GrokBot/comments/1xiyrx0/)), and Reddit and Amazon blocking the computer ([1xa4kex](https://www.reddit.com/r/GrokBot/comments/1xa4kex/), [1xh27k1](https://www.reddit.com/r/GrokBot/comments/1xh27k1/)). A platform bot therefore reads, researches and drafts in the browser, while sends, posts and messages go through the platform's interface, an approved scheduler or the person, at the volume one person would send in a day. Replies that suggest proxies or extra accounts to get past a block are rejected (see [Security and governance](security-and-governance.md)).
- The logins sit on one shared computer. A setup that needs a separate computer, e-mail address and phone number per bot is a custom build. See [Delivery routes](delivery-routes.md).

## The job spec

Each bot that runs unattended has a job spec, written like a job description for a person ([Greg Isenberg, 14:19](https://youtu.be/8ZC1G1ezN5o?t=859)).

| Part | Content |
|---|---|
| Data source | Where the input comes from |
| Schedule | When the bot runs |
| Filter | What it leaves out |
| Output | What a good result looks like |
| Approval | What a person must approve before it leaves |
| Metric | The number that shows it worked |
| Write-back | Where the result is recorded, so the next run starts smarter |

- A bot is trained like a new colleague: small tasks first, corrections written down as rules, scope widened as trust grows ([15:47](https://youtu.be/8ZC1G1ezN5o?t=947)).
- A rule that holds for every research bot: each insight carries a quote, a link or a source ([16:19](https://youtu.be/8ZC1G1ezN5o?t=979)).
- The metric is an outcome. Messages sent is activity; qualified replies are the signal.

## Typical teams

| Team | Bots |
|---|---|
| Newsletter | Chief of staff, research, editorial, social, sales, inbox, platform expert |
| Content | Production, trends, video platform, motion graphics, a weekly group chat |
| Small business | Primary bot as front door; one bot per inbound stream (mail, meetings, front desk) or per platform, each platform bot drafting rather than sending |
| Several projects of one business | Primary bot; one lead per active project; shared specialists; one board row and one room per project |
| Builder | Primary bot as front door; one bot per serious project; one general engineering bot. Coding is handed to a coding agent's command-line tool on the bot's computer or to a cloud coding agent ([Ras Mic with Greg Isenberg](https://www.youtube.com/watch?v=1cWZ7Ekff6E); [Delivery routes](delivery-routes.md#coding-handoff)) |

## Sources

- [Making $$$ with Grok Bot](https://www.youtube.com/watch?v=qQluNEfSVHk) - Greg Isenberg with Billy Howell.
- [Build a 1 Person Media Machine With Grok Bot](https://www.youtube.com/watch?v=vKobP6DkC1E) - Greg Isenberg with Louise de Sadeleer.
- [The $1M+ Solo Grok Bot Business](https://www.youtube.com/watch?v=67BmkptgTms) - Greg Isenberg with Nick Vasilescu.
- [Marketing Engineer: The $1M Job with AI Agents](https://www.youtube.com/watch?v=8ZC1G1ezN5o) - Greg Isenberg.
- [Use Grok Bot Better Than 99% of People](https://www.youtube.com/watch?v=1cWZ7Ekff6E) - Greg Isenberg with Ras Mic.
- [My Grok Bot Setup: How I Keep Everything Organized](https://www.youtube.com/watch?v=tcG1mSRbNGI) - Aaron Makelky.
- [My Grok Bot Setup As An 8 Figure CEO](https://www.youtube.com/watch?v=tarP1aK8UMk) - Chandler Bolt (self-reported figures; ends in a sales pitch).
- [7 Grok Bot agents I use every day](https://www.youtube.com/watch?v=QBmgF1kJSK4) - How I AI, Claire Vo.
- [A Week of Grok Bot Lessons in 10 Mins](https://www.youtube.com/watch?v=TMPUUyQC5aM) - Nate Herk (2026-08-19, beta interface).
- [Team Bots: Grok Bots for your whole team](https://www.youtube.com/watch?v=A3-qLhe46Dw) - Matt Palmer (vendor).
- [How to Build an AI Chief of Staff With Grok Bot](https://www.youtube.com/watch?v=VT-FwZjRPO4) - AI Explored, Michael Stelzner with Michael Hyatt.
- [8 Powerful Grok Bot Routines to Automate Your Business](https://www.youtube.com/watch?v=0fyVaDintWQ) - Moritz Kremb.
- [We Built Grok Bot. Here Are Our 14 Best Bots](https://www.youtube.com/watch?v=xZ5TEaleUdg) - Peter Yang with Peng Zheng and Lauren Tan (vendor engineers, 2026-09-27).
- [How Grok Bot's Top Engineer ACTUALLY Uses Grok Bot](https://www.youtube.com/watch?v=cx5rZARJMM4) - Marlon Roldan (a compilation of Lauren Tan's appearances; the creator sells a usage product).
- [I tried every tip from the Grok Bot team: First time setup demo](https://www.youtube.com/watch?v=szDvF-iX2tY) - Clearmud (2026-08-25).
- [How To Run Multiple Grok Bot Teams](https://www.youtube.com/watch?v=xXZR9RgMxTc) - Moritz Kremb (2026-08-31, before 1.0; sells setup kits).
- [My Grok Bot Setup: The AI Bot Team Running My Real Estate Business](https://www.youtube.com/watch?v=yb8Vq-l7Mis) - Mike Weisman, AI Builders (2026-10-27; sells a community).
- [Most Expensive Grok Bot Mistakes (And How To Avoid Them)](https://www.youtube.com/watch?v=wXChVdv8Z9A) - Van Did This! (2026-09-16).
- [Grok Bot: My Experience after 14 days](https://www.youtube.com/watch?v=sFLRy_jV_Eg) - Helena (2026-09-03, beta).
- [I Tested Grok Bot - Here's What They're NOT Telling You](https://www.youtube.com/watch?v=hGguYFncLUI) - Serop Baghdadlian (2026-10-15; sells a cohort).
- [Paste This Into Grok Bot, Never Run Out Of Usage Again](https://www.youtube.com/watch?v=vR5lzCWpp6o) - Sharbel Ayyoub (2026-11-03; lead generation for an agency).
- [Getting started with Grok Bot](https://www.youtube.com/watch?v=jwogmXNt7o4) - Matt Palmer (vendor, beta); [Grok Bot Q&A with Eric Zakariasson](https://www.youtube.com/watch?v=m3zk6ESdqw4) - Matt Palmer (vendor, 2026-11-06).
- [The ONLY Grok Bot Tutorial You Need 2026](https://www.youtube.com/watch?v=q1IwR88mhaA) - Charlie Chang (2026-09-30).
- Vendor guides: [How I run multiple teams of Grok Bots](https://x.ai/bot/guides/how-i-run-multiple-teams-of-grok-bots), [Grok Bot for engineering](https://x.ai/bot/guides/grok-bot-for-engineering); vendor posts on X on group chats (2026-11-30).
- Grok Bot documentation: How Grok Bot works; Bots; Chat and collaboration; Security (https://docs.grok.com/grok-bot/, read 2026-12-08 and 2026-12-09).
- User reports: r/GrokBot threads 1wv5db6, 1xembjd, 1xact0a, 1xgrf08, 1wi16mo, 1x1d7n9, 1wt33it, 1xe289y, 1yb5hec, 1x85kat, 1y7wy4b, 1vsau1e, 1xvcpki, 1wp3q0i, 1wp291u, 1xiyrx0, 1xa4kex, 1xh27k1; X posts by Yarchi, Morgan Linton, choopyplug1, Manthan Gupta and Carolina Dill; Cursor forum threads 168333, 175615 and 179824. Read 2026-12-08 and 2026-12-09, Reddit through indexed copies.
