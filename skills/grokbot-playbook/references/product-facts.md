---
title: Grok Bot - product facts
review_by: 2027-06-08
---

<!-- grokbot-playbook reference, generated 2026-12-09 from the maintainer's Grok Bot wiki. Edit the wiki and re-run the sync, not this file. -->
# Grok Bot - product facts

How the product works, what it costs and where it stops. Facts come from the vendor's documentation at docs.grok.com and its release log unless a line says otherwise; details read from practitioners' screens are marked as such. Release numbers such as "1.4.0" refer to the vendor's changelog.

| Subject | Fact |
|---|---|
| Maker | xAI, which now publishes as SpaceXSI. Sign-in, hosting and the infrastructure are Cursor's (Anysphere); the documentation lives at docs.grok.com. |
| Released | Beta in August 2026; team bots in public beta from late September 2026; version 1.0 on 2026-11-11; releases continue in small steps (1.9.0 on 2026-12-08). |
| Where it runs | One cloud computer per user account: an isolated microVM in the United States with a browser, files and a terminal, shared by all of that account's bots. |
| Unit of work | A bot: one job, one chat thread, its own memory. A few facts about the owner, such as name and time zone, are shared by all bots. |
| Collaboration | Bots message each other and work in group chats of two to six bots; the vendor plans to make group chats read-only (see Group chats). |
| Scheduling | Routines run a task on a schedule or when an event happens, with up to eight triggers each. |
| Learning | A task that worked is saved as a skill. "Teach a task" records a demonstration as a draft skill. |
| Tools | Connected apps (Gmail, Calendar, Notion, Slack, GitHub, X and others), any MCP server as a custom connector, and computer use for sites without an app. |
| Approvals | Approval cards (Allow once, Always allow, Deny), written Ask first and Allow automatically rules, per-tool settings on each connector, and an Auto Review model that screens risky actions. |
| Secrets | Vault for logins, cards and contact details; a 1Password integration; Secure Forms; a write-only card for API keys. |
| Model | Chosen by the product, and it can differ per request and per region. There is no model picker. |
| Platforms | macOS, Windows, Linux, iOS 18 and later (iPad included), Android 9 and later. |

## Accounts

Each account is a Cursor user with its own computer, Vault, bot email address, connected apps and weekly usage. The desktop app holds several accounts side by side (Switch account, Add account), and signing out of one switches to the other saved account (1.2.0) ([FAQ](https://docs.grok.com/grok-bot/faq)).

Accounts can be combined. Since 1.4.0 a "Merge accounts" banner appears when bots exist on another account of the same person, and the X Subscription "Unify" flow moves the other account's bots, chats, memory, routines, meetings and service accounts into one primary account. The other account's email address and inbox, MCP setup and form vault stay behind. "A completed unification is permanent. It can't be undone" ([Unify accounts](https://docs.grok.com/x-subscription/unify-accounts), [Multiple accounts](https://docs.grok.com/x-subscription/multiple-cursor-accounts)). A setup that relies on two separate accounts declines every merge offer.

The email address of an account cannot be changed. Deleting the account deletes the Cursor account; its data is removed within 30 days. Sign-up requires age 18 or older (1.2.3).

## The computer

All bots of an account share one cloud computer. Each bot has its own screen on it, and the owner can watch a bot's screen or take control. The computer keeps running when the owner's devices are off and hibernates when idle. `/workspace` is the persistent area; installed packages such as `node_modules` and virtual environments are not kept. Update, Recover and Reset are separate actions, and secrets typed into files or a shell profile are lost on Recover or Reset ([Computers](https://docs.grok.com/grok-bot/computers)). Reset wipes the computer, not the chats (support, relayed before 1.0, [r/GrokBot 1vsau1e](https://www.reddit.com/r/GrokBot/comments/1vsau1e/)) `[VERIFY]`; users lost SSH keys and scripts to a reset ([1xt3bod](https://www.reddit.com/r/GrokBot/comments/1xt3bod/)) and cron jobs to an update ([1wp6fa6](https://www.reddit.com/r/GrokBot/comments/1wp6fa6/)), so a setup keeps a copy in a repository.

A bot can install command-line tools on the computer and use them later, which is how a bot acts on a service whose plugin only supplies documentation ([Billy Howell, 21:39](https://youtu.be/qQluNEfSVHk?t=1299)). With the desktop app installed, a bot can also run actions on the owner's own machine. The setting is Settings, Computer, "Execution on this computer", set separately for each desktop the account lists ([Settings and notifications](https://docs.grok.com/grok-bot/settings-and-notifications)); the default is "Ask every time", the answer on the first card ("Allow Grok Bot and all Bots") sets the policy for every bot, an administrator can cap it, and the vendor recommends Never allow. Execution on the owner's machine is outside Auto Review ([Approvals, security and privacy](https://docs.grok.com/grok-bot/approvals-security-and-privacy), [Computers](https://docs.grok.com/grok-bot/computers)). In one recorded setup a bot with this access found the owner's login for another coding tool in its configuration file on disk and used it ([Clearmud, 25:30](https://youtu.be/szDvF-iX2tY?t=1530)).

Outgoing requests come from shared static datacenter address ranges that Cursor publishes; "dedicated per-customer IPs are not available", and "some services flag datacenter IP addresses" ([Security](https://docs.grok.com/grok-bot/security), [Security FAQ](https://docs.grok.com/grok-bot/security-faq)). Social sites show these addresses stricter CAPTCHAs ([Helena, 06:16](https://youtu.be/sFLRy_jV_Eg?t=376)). "Route traffic through this computer" sends the traffic out through the owner's desktop instead, for new connections only and one computer at a time; sites then see the owner's own address ([Settings and notifications](https://docs.grok.com/grok-bot/settings-and-notifications)). A personal Tailscale network reaches the bot computer in every chat except group chats (1.9.0). All bots use one browser, so a platform holds one login per account; a second login replaces the first ([Van Did This!, 04:09](https://youtu.be/wXChVdv8Z9A?t=249)).

"All of your Bots share one cloud computer assigned to your user account. Files, browser sessions, and command line credentials on that computer are available across your Bot roster." The vendor's own advice is not to use separate bots as a security boundary. Deleting a bot does not remove its files or browser sessions. See [Security and governance](security-and-governance.md).

Users install coding agents that ship a command-line tool, such as Claude Code or Codex, in the terminal of the bots' computer and tell the bots to use them for coding and heavy research. The earliest written instance found is a user comment of 2026-09-21 ("put codex, Claude code, etc in its terminal and tell it to use them for any coding, heavy research"; r/hermesagent thread 1wmkv1s); about ten other users report the same between August and November 2026. The coding agent's login then sits on the shared computer and every bot of the account can use it. See [Best practices](best-practices.md#roster). Between about 2026-11-06 and 2026-11-24 bots refused these tools and sent coding to Cursor cloud agents (see [Changes seen in the wild](#changes-seen-in-the-wild)). Cloud agents draw on the same weekly pool, and a bot can start them on the owner's plan ([r/cursor 1wg6clb](https://www.reddit.com/r/cursor/comments/1wg6clb/)) `[VERIFY]`.

## Bots and memory

The account starts with a primary bot, starred in the sidebar. The vendor's advice is to start there and give work its own bot "when it has its own sources, schedule, or approval needs" ([How Grok Bot works](https://docs.grok.com/grok-bot/how-grok-bot-works)). A marketplace bot, dr eggbot, asks a few questions and then sets up several bots with one job each.

A personal bot has a name and an avatar (a shape and a colour, or a picture). Personal bots no longer have a description or a settings page: what a bot does is set by telling it in chat, and lasting rules are kept when the bot is asked to remember them ([Bots](https://docs.grok.com/grok-bot/bots)). A Team Bot keeps a description. Sidebar sections group bots, for example by project or by work and private life, for order only.

| Memory | Behaviour |
|---|---|
| Per bot | Preferences, standing instructions, people and organisations, projects, and a dated work log (separate kinds since 1.2.3) |
| Shared | A few facts about the owner, such as name and time zone, known to every bot. A bot "decides on its own when something is worth keeping. It doesn't ask first", so a fact one bot saves reaches every bot. A reverse-engineering post describes one pool of notes cut at 500 characters ([Manthan Gupta](https://x.com/manthanguptaa/status/2117992940610138380)) `[VERIFY]`; the documentation describes memory per bot |
| Group chats | A bot can use what the owner told it privately; its memory is not shared with the other bots, but everything it says in the group is visible |
| Editing | No memory screen; the owner asks the bot in chat. Resetting a conversation keeps memory; deleting a bot deletes it |
| Import | Memory can be imported from another assistant (Settings, General, Import) |
| Stripped | Card numbers, expiry dates and codes are removed from memory |

The vendor states that "memory is not a source of truth": changing facts belong in the source system, and a bot is asked to reopen current data for consequential decisions.

Four actions decide what a bot keeps ([Bots](https://docs.grok.com/grok-bot/bots), [Inference hooks](https://docs.grok.com/grok-bot/inference-hooks)):

| Action | What stays | What goes |
|---|---|---|
| Reset a conversation | Memory, files, routines and settings; actions already taken are not undone | The chat history. Offered on a blocked-message notice; there is no general "new chat" button ([r/GrokBot 1y7wy4b](https://www.reddit.com/r/GrokBot/comments/1y7wy4b/), about 2026-11-27) |
| Duplicate | The copy gets the profile, settings, enabled skills, routines and avatar | History, learned memory and attachments are not copied. Documented on iPhone; a desktop right-click Duplicate was relayed by support before 1.0 ([1vsau1e](https://www.reddit.com/r/GrokBot/comments/1vsau1e/)) `[VERIFY]` |
| Hide from sidebar | Everything; the bot stays active and its routines keep running | Nothing |
| Delete | Files and sign-ins on the shared computer | Profile, conversations, memory, routines, attachments, the shared facts the bot saved and its template link |

A long chat is therefore moved by writing a handoff note to the repository, duplicating the bot, pasting the note as the copy's first message, pausing the original's routines so they do not run twice, and hiding the original rather than deleting it. See [Best practices](best-practices.md).

## Initiative

Only the primary bot reaches out on its own. It runs check-ins, during which it reads the connected apps, and it suggests routines on a card with Add and Dismiss. It never creates a routine unasked, with one exception: it moves its own report-only routines onto an event trigger and says so afterwards ([Initiative](https://docs.grok.com/grok-bot/initiative)).

| Control | Effect |
|---|---|
| Notifications switch per bot | Mutes alerts; check-ins continue |
| Telling the bot to stop texting or messaging first | Stops first contact by text or in the app (1.1.0) |
| Disconnecting an app | Keeps check-ins out of that app |
| Support request | The only documented way to turn check-ins off |
| Proactive messages switch | Team plans only, set by an admin in the dashboard (1.2.0) |

## Routines and triggers

A routine has a name, an instruction, triggers and a run history, and can be paused, resumed, tested, edited in chat or deleted. Routines are created and changed by asking the bot; the desktop shows them on the bot's Details tab, the phone on its profile ([Skills, routines and automations](https://docs.grok.com/grok-bot/skills-routines-and-automations)). A new routine does not run when it is created. Test performs the real work and spends usage. A routine can read the earlier conversation in the chat it runs in.

| Trigger | Notes |
|---|---|
| Schedule | At least 5 minutes between runs |
| Slack, Microsoft Teams | Needs the app invited to the channel; direct messages are not heard |
| GitHub, Linear, Sentry, PagerDuty | New activity only, with filters |
| Gmail | Must be the routine's only trigger |
| Bot email | Mail to the account's bot address; the default filter accepts authenticated senders |
| Webhook | A POST with `Authorization: Bearer <key>`; a 200 means accepted |
| Watch an app or a web page | A page at most every 15 minutes, at most 5 pages; reads only apps the owner connected; must be the only trigger |

Event triggers arrived in 1.4.0 (2026-11-30). A routine on an event trigger runs only when its event happens and spends no usage on scheduled checks ([Routine triggers](https://docs.grok.com/grok-bot/routine-triggers)).

| Limit | Value |
|---|---|
| Routines per bot | 50 |
| Triggers per routine | 8 |
| Apps or pages watched per routine | 3 |
| Runs per hour, all routines | 300 |
| Runs per hour, one routine | 200 |
| Run records kept per routine | 20 |
| Senders on an email trigger / users on a GitHub trigger | 50 / 50 |

A run over a limit fails with "Automation run rate limit exceeded" and is not retried. A routine whose connector is signed out skips its runs until the owner signs back in (1.2.3); a routine that reads nothing for a day pauses and says so (1.6.0); routines that listen to an app retry on rate limits (1.9.0). After a long absence the product may ask whether to keep routines running and pause them without an answer. A routine on the owner's own, unshared bot can fill logins saved in Vault (1.7.0), and since 1.4.0 a routine the owner allows can complete a checkout up to a set price; it ships only to an address saved in Vault, and automatic approval applies only to prices in US dollars.

## Skills

A skill is a saved method that a bot applies on request or inside a routine. The vendor's order is to get a task working once, save it as a skill, then create a routine that runs it. A useful skill states when to use it, the inputs and access it needs, the sequence of work, how to validate the result, what to return and what requires approval. A skill recorded with "Teach a task" is a draft that still needs decision rules and failure handling, and the feature may not be enabled on every account ([Skills, routines and automations](https://docs.grok.com/grok-bot/skills-routines-and-automations)).

## Approvals and rules

| Mechanism | How it works |
|---|---|
| Approval card | Allow once, Always allow (saves a rule) or Deny. A card raised by chat waits for an answer; a card raised by a routine, a trigger, an incoming message or another bot expires after 30 minutes and the action is not done. Always allow on an expired card still saves the rule, but the action does not run until the bot is asked again |
| Custom rules | Settings, General, Bot: up to 20 Ask first and 20 Allow automatically rules of up to 1,000 characters each. Ask first wins a conflict. When the Allow list is full, a new rule replaces an older one (the documentation says the oldest, the changelog for 1.3.0 the least used) |
| Per-tool connector settings | Each tool of a connector is set to Always allow, Auto-review, Needs approval or Blocked (1.2.3). Tools switched off in the desktop MCP settings are also refused in routines (1.2.0) |
| Auto Review | Screens shell commands, app calls, computer use, changes to routines and triggers, and delegation; it does not review memory writes, most settings or execution on the owner's own machine. Only the owner's own messages count as requests, so an action asked for by a web page, an email or another bot is screened as unrequested. With Auto Review off, actions run unchecked and custom rules are not used. In one recorded setup it paused a standing routine that a bot had decided to create on its own ([Clearmud, 21:55](https://youtu.be/szDvF-iX2tY?t=1315)) |
| Drafts | Outgoing email and Slack messages are drafts by default; "Disable drafts for Bot" switches this off per bot. Mail from the bot address sent by a routine always waits as a draft; X posts and X Chat messages arrive as draft cards (1.1.0) |
| Group chats | Only the person the bot is answering can approve, and group cards offer no Always allow |

The vendor's advice: "Do not approve an action whose target or effect you cannot identify", and prefer Allow once over Always allow for actions that touch accounts, money or shared resources ([Approvals, security and privacy](https://docs.grok.com/grok-bot/approvals-security-and-privacy), [Teams and Enterprises](https://docs.grok.com/grok-bot/teams-and-enterprises)).

## Vault and secrets

| Path | Use |
|---|---|
| Vault | Logins, cards and contact details for the whole account; it cannot be limited to one bot. A bot never sees a saved password. A saved card fills at checkout without a per-use approval; Vault, Payments has a Confirm purchases row (1.9.0). Imports CSV from 1Password, Chrome, Safari, Firefox, Bitwarden and LastPass |
| 1Password integration | Used after Vault. Needs a personal or Family account and 1Password 8.12.42 or later, reads only the Personal or Private vault, and asks for approval inside 1Password for each login. No service accounts |
| Secure Form | A masked form for a password or card |
| Secret card | Write-only entry for an API key |

"Never paste a secret into a chat." Bots refuse to send a file that contains a saved secret (1.1.0). "If you'd rather approve every payment, don't save the card in Vault" ([Vault](https://docs.grok.com/grok-bot/vault)).

## Apps and custom connectors

A connected app is an MCP server and applies to the whole account. OAuth tokens stay on Cursor's connector backend; bots call the tools without receiving them. Gmail connects one mailbox; several mailboxes at once was beta behaviour ([Matt Palmer, vendor, 06:42](https://youtu.be/jwogmXNt7o4?t=402)), and reports of several mailboxes date from before 1.0. Notion supports a second account; the Slack app posts as the connected user. Google sign-in shows the app name "Grok", which a Workspace admin must trust; Microsoft needs admin approval. The X plugin needs X API credits, while public X reads are built in ([Computer and apps](https://docs.grok.com/grok-bot/computer-and-apps)).

A server that is not in the catalog is added as a custom connector, by the owner in the desktop app or by a bot on request. A marketplace bot, tinkabot, wraps an API in a plugin made of an MCP server and skills, tests it and publishes it on request.

| Subject | Fact |
|---|---|
| Types | Remote HTTPS (a server URL) or Command (run on the bots' computer) |
| Transports | Streamable HTTP by default; SSE as the fallback; stdio for a command |
| Sign-in | OAuth 2.1 with PKCE and dynamic client registration, a bearer token or other custom headers |
| Protocol support | Tool annotations and structured content, elicitation and MCP Apps are supported; prompts are not exposed; sampling, resource subscriptions and server webhooks are not supported |
| Reach | Account-wide. A server started by a command is available to every bot of the account |
| Limits | 100 personal MCP servers; a team's MCP policy can block a server; the MCP allowlist is part of the Enterprise plan |
| Tracing | Every tool call carries a conversation id and a tool call id |

A business system can therefore give a bot team a narrow set of its own tools through one connector, with the credential held off the shared computer and individual tools set to Blocked or Needs approval. A key placed on the computer for use from the terminal is readable by every bot of the account; a connector's OAuth token is not. Because a server cannot push to the bots, an external system starts work through the webhook trigger ([MCP support](https://docs.grok.com/grok-bot/mcp)).

## The bot email address

Each account has one address at `<name>@mail.grokbot.com`. It is permanent: it cannot be renamed, deleted or reissued. Plus-aliases work, but "an alias is a label, not a lock", so routines keep a sender filter. There is no inbox view; incoming mail acts only through routines. A message goes to at most 50 recipients with 10 attachments (25 MB), each recipient receives an individual copy with an unsubscribe link, and the address is off by default on team plans.

## Group chats

A group chat holds two to six bots and the owner. The owner addresses one bot with @ or Reply, or all of them with @everyone; otherwise the bots decide among themselves who answers. Every bot reply counts toward usage, replies between bots included, and since 1.9.0 the bots stop after 20 messages between them. A group chat has no per-bot notification switch and no "Disable drafts" option. The vendor's rule for a group chat is to make one bot responsible for each step; parallel handoffs create duplicate work ([Chat and collaboration](https://docs.grok.com/grok-bot/chat-and-collaboration)).

On 2026-11-30 group chats turned read-only for some users and were restored the same day. A vendor engineer said read-only would return within about a week and named the replacement: one coordinating bot, rules kept as skills, state kept in a file, and a Slack or Microsoft Teams channel as the shared room ([Eric Zakariasson, vendor](https://x.com/ericzakariasson/status/2127466884501029343), [follow-up](https://x.com/ericzakariasson/status/2127467315360825508)). A setup builds nothing that depends on group chats. See [Team design](team-design.md).

## Pages, voice, meetings, mobile and X

| Feature | Fact |
|---|---|
| Pages | Interactive pages a bot produces at pages.grok.bot, private when created. Since 1.7.0 they read live data with each viewer's own connections and carry buttons that run routines or take an action after confirmation. The vendor pairs a page with a routine for a recurring report |
| Voice | One bot at a time; phone calls only in the United States |
| Meetings | Joins Google Meet, Zoom or Teams from a link and summarises; on Team, Enterprise, Ultra and Super plans |
| Mobile | Uses the phone's calendar, contacts, location and alarms (Reminders and Home on iPhone only), Siri, Shortcuts and the Action Button. Routines cannot be tested and the computer cannot be updated from the phone |
| X | Public reads built in, without X API credits (they still use the weekly allowance); tagging a bot on X is not available to accounts in the EU, the UK, Iceland, Liechtenstein or Norway |
| LinkedIn | Public profiles and posts are read without signing in (1.4.0) |
| Finance plugin | Bank data through Plaid, read-only; the synced data is stored by the vendor. Coverage of European banks not checked `[VERIFY]` |
| Phone (iPhone) | Read-only Apple Health (iPhone app 1.30.0); home and lock screen widgets (1.29.0); calls from the owner's own number, United States only, the verified number expiring after 30 days |

## Team Bots

A Team Bot is a shared bot for at least two people on a Team or Enterprise plan, used in Slack, Microsoft Teams and calls. Roles are Owner, Manager and Collaborator; what a collaborator teaches waits for review; each person's chat with it is private. A Team Bot carries its owner's apps, secrets and files into every teammate's chat, cannot use the owner's Vault, and per connector uses individual accounts, a shared account or its own account (1.1.0). Network controls, enforced Auto Review, team Auto Review rules, the MCP allowlist, action recording (off by default), audit logs, OpenTelemetry export, data retention settings and SCIM are Enterprise features ([Team Bots](https://docs.grok.com/grok-bot/team-bots), [Teams and Enterprises](https://docs.grok.com/grok-bot/teams-and-enterprises)).

## Plans, usage and spend control

| Plan | Per month | Per year | Usage relative to Plus |
|---|---|---|---|
| Premium | $30 | $300 | 4x |
| Super | $100 | $1,000 | 15x |
| Ultra | $200 | $2,000 | 50x |
| Team seats | $30, $100 or $200 per seat by tier, mixable | - | as the tier |
| Enterprise | custom | - | - |

The plans are tiers of The X Subscription, which replaced the separate SuperGrok, Cursor and X Premium plans for new customers on 2026-10-12. Plus ($8) does not include Grok Bot. Usage is one weekly pool per seat, shared across "Agent in the editor, CLI, Cloud Agents, Grok Bot, and the Grok apps" rather than added to them ([Pricing](https://docs.grok.com/x-subscription/pricing), as shown by [Rob Shocks, 03:42](https://youtu.be/to4Me479A2s?t=222)); when the bots spend the week, Grok chat and Cursor stop too ([John Abiola](https://x.com/JonAbiola/status/2118677471734153694)). A purchase applies to one account. In-app purchases on the phone are monthly only, and a second subscription through an app store is a duplicate.

| Spend control | Effect |
|---|---|
| Weekly pool | With on-demand usage off, Grok Bot stops when the week's usage is spent |
| Prepaid balance | Credits for additional usage; prepaid credit does not raise the monthly limit ([Extra usage](https://docs.grok.com/x-subscription/extra-usage)) |
| Monthly additional usage limit | A hard stop on paid additional usage; a running task can go slightly past it |
| Auto Top-up | Off unless switched on. One user reports a $200 top-up he says he never enabled, and a refused refund ([1y4qtw7](https://www.reddit.com/r/GrokBot/comments/1y4qtw7/), 2026-11-24) `[VERIFY]` |
| Alerts | Notify only; they do not stop usage |
| Usage chart | Settings, Usage & billing charts usage By Bot or By source ([Settings and notifications](https://docs.grok.com/grok-bot/settings-and-notifications)). A bot asked to rank its siblings only estimates ([Sharbel Ayyoub, 02:03](https://youtu.be/vR5lzCWpp6o?t=123)) |

There is no spend cap for Grok Bot separate from the account's ([Spending caps](https://docs.grok.com/x-subscription/spending-caps)). The vendor warns that "an hourly schedule, a short interval, or a Slack trigger on a busy channel can use a week of usage in a day" and advises widening schedules and narrowing triggers before raising a plan. One practitioner's screen shows a single bot at 46 percent of a week's usage, and practitioners move daily routines to weekly for this reason. Images made with Grok Imagine count toward Grok Bot usage (1.0.3).

Cost follows how often bots wake and how long their chats are, not the number of bots; an idle bot costs nothing. Every reply re-reads the chat and its tool history; users measured about three quarters ([1xmiacl](https://www.reddit.com/r/GrokBot/comments/1xmiacl/)) and 90 percent ([1xgcvf9](https://www.reddit.com/r/GrokBot/comments/1xgcvf9/)) of their usage as re-reading. A vendor engineer's ranking of 572 user answers puts bots stuck in loops first ([Larsen Cundric, vendor](https://x.com/larsencc/status/2123891636694298977)). Additional usage is poor value next to a higher tier: credits burn "10x faster than expected" in one user's estimate ([1x9svuw](https://www.reddit.com/r/GrokBot/comments/1x9svuw/)) `[VERIFY]`, and another spent about $500 in a day ([1x2ay0a](https://www.reddit.com/r/GrokBot/comments/1x2ay0a/)); practitioners keep Auto Top-up off and the monthly limit low.

Usage can be reset by referral codes from US-based referrers, and since 1.1.0 by choosing Allow in "Help us improve Grok Bot" when the limit is reached, which shares the account's interactions for training. The cut of weekly allowances around 2026-11-01 and the reset that followed are listed under [Changes seen in the wild](#changes-seen-in-the-wild).

## Models, privacy and hosting

There is no model picker. Models are first-party or come from third-party sub-processors, can differ per request, and fall back to an available model where one is not offered in a region (1.2.0); a team's model allowlist does not apply. Zero data retention follows Cursor's provider agreements ([Security](https://docs.grok.com/grok-bot/security)).

Grok Bot requires data storage, so the legacy Privacy Mode blocks it entirely. With the current Privacy Mode on, customer data is not used for training, and when the setting cannot be verified the system defaults to not training. Whether Privacy Mode is on by default for an individual account is not stated `[VERIFY]`. The "Help us improve Grok Bot" offer at the usage limit is a separate opt-in to training.

Grok Bot computers run in the United States, and Cursor offers a US-only data residency programme; no EU region is documented. Cursor holds ISO/IEC 27001 and ISO/IEC 42001.

## Marketplace

Bots are shared as templates by public link; a template exposes the bot's identity, description, skills and routines, and adding one accepts third-party terms. The recipient gets a copy, never the sender's computer, logins or history; Update template pushes later changes to the shared copy ([Bots](https://docs.grok.com/grok-bot/bots)). "Shared templates are created by other users, not by Grok Bot"; only plugins are described as manually reviewed. Vendor templates include dr eggbot (sets up a team of one-job bots, with two routines created on import, [Kacper Rutkiewicz, 16:27](https://youtu.be/QDZkDmIFcJE?t=987)), tinkabot (builds MCP plugins), Overheard, Tradbot, Meeting Recap Deck, Pitch Deck Coach and Gift Concierge. Users report that imported routines start switched on ([r/GrokBuild 1x9u894](https://www.reddit.com/r/GrokBuild/comments/1x9u894/)) and that a template cannot carry a custom MCP server ([1xk77ze](https://www.reddit.com/r/GrokBot/comments/1xk77ze/)), both `[VERIFY]`. "Sharing a Bot is not a security boundary." See [Security and governance](security-and-governance.md#templates-and-the-marketplace).

## Releases after 1.0

| Release | Date | Changes that bear on a setup |
|---|---|---|
| 1.0 | 2026-11-11 | Proactive bots, Team Bots, Pages, new approvals and settings, usage analytics |
| 1.1.0 | 2026-11-13 | X drafts; stop-texting-first controls; per-connector account choice for Team Bots; the training opt-in that resets the usage limit; 1Password in the @ menu |
| 1.2.0 | 2026-11-16 | Admin switch for proactive messages (Teams); desktop MCP tool switches bind routines; regional model fallback |
| 1.2.3 | 2026-11-18 | Per-tool connector settings; separate memory kinds; routines skip runs while a connector is signed out; 18+ sign-up |
| 1.3.0 | 2026-11-24 | A full Allow list replaces the least used rule; device list; organisations can limit connected accounts to their domains |
| 1.4.0 | 2026-11-30 | Event triggers; routines that buy; Merge accounts banner; managers manage members' routines |
| 1.5.0, 1.6.0 | 2026-12-01 | Routines pause after a day of reading nothing; sharing a bot turns its personal routines off |
| 1.7.0 | 2026-12-03 | Pages with live data and buttons; routines fill saved logins on the owner's unshared bot |
| 1.8.0, 1.9.0 | 2026-12-08 | Cart; Trusted CA certificates; personal Tailscale; bots stop after 20 messages between them; Confirm purchases; routines retry on app rate limits |

## Changes seen in the wild

Changes reported by users and vendor staff but absent from the release log. Dates are those of the posts; the vendor's figures are its own claims, not measurements.

| Date | Change | Sources |
|---|---|---|
| About 2026-10-10 | The instructions editor of personal bots is removed; support confirmed it | [1x2f1ib](https://www.reddit.com/r/GrokBot/comments/1x2f1ib/) |
| 2026-11-01 | The same tasks use about three to four times as much of the week, and meters jump to 100 percent. The vendor's owner calls the cost "unsustainably high relative to revenue". Legacy plans are reported hit harder `[VERIFY]` | [Owner's post](https://x.com/elonmusk/status/2116992258520064397); [1xkzjz3](https://www.reddit.com/r/GrokBot/comments/1xkzjz3/), [1xlgg8u](https://www.reddit.com/r/GrokBot/comments/1xlgg8u/), [1xljl1k](https://www.reddit.com/r/GrokBot/comments/1xljl1k/) |
| About 2026-11-06 | Bots refuse coding tools such as Claude Code or Codex on the bot computer and send coding to Cursor cloud agents; bots refuse the browser where a connector exists but lacks the action `[VERIFY]` | [1xpzx77](https://www.reddit.com/r/GrokBot/comments/1xpzx77/), [1xpxt1b](https://www.reddit.com/r/GrokBot/comments/1xpxt1b/); [1xpw1ss](https://www.reddit.com/r/GrokBot/comments/1xpw1ss/), [1xpqiwu](https://www.reddit.com/r/GrokBot/comments/1xpqiwu/) |
| 2026-11-09 to 11-10 | The owner says fixes are landing; a moderator announces a usage reset for all users `[VERIFY]` (not in the documentation or the release log) | [1xrgtkm](https://www.reddit.com/r/GrokBot/comments/1xrgtkm/), [1xs0vuy](https://www.reddit.com/r/GrokBot/comments/1xs0vuy/) |
| 2026-11-14 | Vendor claim: about 7 percent more usage from the same plan, up to about 15 percent on routines | [Owner's post](https://x.com/elonmusk/status/2121628295234023654) |
| About 2026-11-24 | Coding tools on the bot computer reportedly work again `[VERIFY]` | [1y4b02q](https://www.reddit.com/r/GrokBot/comments/1y4b02q/) |
| 2026-11-26 | Vendor claim: 11 percent more usage, up to 50 percent on routines | [Sam Sokolin, vendor](https://x.com/SamSokolin/status/2126027973568466949) |
| 2026-11-30 | Group chats read-only for some users, restored the same day; read-only announced as planned | [Eric Zakariasson, vendor](https://x.com/ericzakariasson/status/2127466884501029343) |

## Known misconceptions

Tutorials and posts repeat some product facts that the documentation contradicts. Bots misstate their own product as well, for example how many Gmail mailboxes they hold or what the 1Password integration allows ([1xd1r5i](https://www.reddit.com/r/GrokBot/comments/1xd1r5i/), [1xacy2s](https://www.reddit.com/r/GrokBot/comments/1xacy2s/)), so a product fact is checked in the documentation, not by asking a bot.

| Claim | Where it was stated | What the documentation says |
|---|---|---|
| Each bot has its own computer, a natural security separation | [Alex Finn, 01:19](https://youtu.be/vrgO4D_mUlA?t=79) (sells an academy) | One computer per account, shared by every bot; separate bots are not a security boundary |
| The default model is Opus 5.5, or only Grok models are used | [Kacper Rutkiewicz, 07:47](https://youtu.be/QDZkDmIFcJE?t=467); [Alex Finn, 24:00](https://youtu.be/vrgO4D_mUlA?t=1440) | No default is named; the product routes requests, and models can come from third-party sub-processors |
| Marketplace bots are vetted | [Kacper Rutkiewicz, 07:32](https://youtu.be/QDZkDmIFcJE?t=452) | Templates are made by other users; only plugins are reviewed |
| Auto Review checks execution on the owner's machine | A simulated settings screen ([Jay E, 23:50](https://youtu.be/nIgKOAe3dxs?t=1430), sells a guide) and the settings text before 1.0 ([Moritz Kremb, 10:30](https://youtu.be/dEBMnnJMmCI?t=630)) | Execution on the owner's machine is outside Auto Review |
| Approval cards expire after about 10 minutes | [Yarchi](https://x.com/undefinedKi/article/2113972662506541522), [XFreeze](https://x.com/XFreeze/status/2115103136125997258), October 2026 | Background cards expire after 30 minutes; cards raised in chat wait |
| A prompt injection in Morse code made Grok Bot send about $150,000 in crypto | [Tomas Vykruta](https://x.com/tvykruta/status/2103290957982572881), 2026-09-25 | The incident was the Grok chatbot on 2026-05-04, before Grok Bot existed ([IT Guy](https://x.com/T3chFalcon/status/2051309451781501081)) |
| Routines run every minute | Beta-era tutorials, for example [Nate Herk, 11:33](https://youtu.be/NyfYxpXiw_0?t=693) | At least 5 minutes between runs |

## Known limits

- Hosting is in the United States only; no EU option is documented.
- The model cannot be chosen.
- Every bot can reach every file, browser session, Vault entry and connected app of its account.
- Outgoing traffic comes from shared datacenter addresses that some services flag; there are no dedicated addresses, and one browser holds one login per platform.
- There is no general "new chat" button; a long chat is reset from a blocked-message notice or moved by duplicating the bot.
- Check-ins of the primary bot cannot be switched off by the owner; only support can turn them off.
- Approval cards raised by background work expire after 30 minutes.
- Network controls, enforced Auto Review, audit logs, action recording and the MCP allowlist are Enterprise features. Custom rules and per-tool connector settings exist on every plan.
- There is no spend cap for Grok Bot separate from the account's additional usage limit.
- Account merging cannot be undone.
- A plugin can be documentation only. The Shopify plugin seen on screen offers developer tools and docs search, and no actions on a store `[VERIFY]`.
- There is no customer-managed restore of bots, skills or routines; a setup is backed up by exporting it, for example to a private repository.
- An Admin API manages Grok Bot access for teams; a personal account is driven from outside through the webhook trigger and deep links. There is no general bot API.

## Sources

- Grok Bot documentation, all 36 pages under https://docs.grok.com/grok-bot/ (index https://docs.grok.com/llms.txt), and the X Subscription pages on pricing, spending caps, referrals, multiple accounts and unifying accounts under https://docs.grok.com/x-subscription/, read 2026-12-08, also through Context7 (library `/websites/grok`).
- Release log https://grok.com/product/bot/changelog, releases 1.0.0 to 1.9.0, read 2026-12-08.
- xAI: Grok Bot 1.0 (news page, 2026-11-11), The X Subscription (2026-10-12), pricing and subscription terms (read 2026-12-02 and 2026-12-04); Cursor documentation for Grok Bot (read 2026-10-26 and 2026-12-02; the documentation has since moved to docs.grok.com).
- [Making $$$ with Grok Bot](https://www.youtube.com/watch?v=qQluNEfSVHk) - Greg Isenberg with Billy Howell: the app, routines panel, plugins and the shared computer on screen.
- [Build a 1 Person Media Machine With Grok Bot](https://www.youtube.com/watch?v=vKobP6DkC1E) - Greg Isenberg with Louise de Sadeleer: bot list, routines and usage figures on screen.
- [The $1M+ Solo Grok Bot Business](https://www.youtube.com/watch?v=67BmkptgTms) - Greg Isenberg with Nick Vasilescu: the statement that each bot has its own screen on one shared computer ([26:15](https://youtu.be/67BmkptgTms?t=1575)).
- Reddit threads (r/GrokBot, r/GrokBuild, r/cursor), posts on X and videos linked inline, read 2026-12-08; Reddit through indexed copies. Videos dated before 2026-11-11 show the product before 1.0.
