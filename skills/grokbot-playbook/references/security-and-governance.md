---
title: Grok Bot - security and governance
review_by: 2027-06-08
---

<!-- grokbot-playbook reference, generated 2026-12-09 from the maintainer's Grok Bot wiki. Edit the wiki and re-run the sync, not this file. -->
# Grok Bot - security and governance

A bot team holds logins, reads business data and prepares messages to customers. This page states what the product controls, what it does not, and which controls a deployment adds.

## The shared computer

All bots in an account run on one cloud computer. Each bot has its own screen on that computer and no machine of its own ([Nick Vasilescu, 26:15](https://youtu.be/67BmkptgTms?t=1575)).

- A file saved by one bot is readable by every other bot.
- A website login made by one bot is available to every other bot.
- Unrelated work in one account mixes its context as well as its files.
- A coding tool signed in with a key on the computer is every bot's tool ([Rob Shocks, 13:22](https://youtu.be/to4Me479A2s?t=802)).
- A fact one bot saves to the owner's shared memory reaches every bot, so text a bot read in a mail or on a web page can travel to the others.
- Logins outlive the bot that made them: deleting a bot leaves its files and sign-ins on the computer ([Bots](https://docs.grok.com/grok-bot/bots); [Andrew Benson](https://x.com/AndrewBenson/status/2090528304411668657)).

The consequences for a deployment are one account per client and per project, and no login on the computer that a bot in that account should not be able to use.

The vendor's documentation says the same in its own words: "All of your Bots use the same cloud computer, sharing its files, browser sessions, and app logins", and "Apps are account-wide. A connected app is available to every Bot you run." Its advice for a boundary is a separate user: "When a workload needs its own computer and credential set, give it its own Cursor user." Isolation between users is strict; each user's computer is its own virtual machine. A second team does not help, because one computer serves every team a member belongs to.

Two accounts separate one owner's work from a client's. They do not separate one client from the next: each further client needs a further account or stays off the product.

A private network reached from the bot computer, such as a personal Tailscale network (1.9.0) or a home machine over SSH ([r/GrokBot 1x1d7n9](https://www.reddit.com/r/GrokBot/comments/1x1d7n9/)), is open to every bot. A machine reached this way gets an unprivileged user, no owner logins and a fixed list of commands (rule D3.2).

Execution on the owner's own computer, through the desktop app, is one switch for every bot: the first card reads "Allow Grok Bot and all Bots", the setting lives under Settings, Computer, "Execution on this computer", and it is outside Auto Review. In one demonstration a coding bot given this access found the owner's login for another AI tool in a configuration file and used it ([Clearmud, 21:34 and 25:30](https://youtu.be/szDvF-iX2tY?t=1294)). Every session and key on that machine is then within reach of every bot. The vendor recommends Never allow; a machine that holds client logins keeps it there. Tutorials before 1.0 run it on Always allow, vendor staff included ([Matt Palmer, vendor, 10:37](https://youtu.be/jwogmXNt7o4?t=637)), under a settings text that claimed Auto Review "still checks everything first" ([Moritz Kremb, 10:30](https://youtu.be/dEBMnnJMmCI?t=630)); the current documentation says it does not.

## Initiative and check-ins

Only the account's primary bot acts without being asked. It runs check-ins, during which it reads the connected apps, and it suggests routines on a card. It never creates a routine unasked, but it moves its own report-only routines onto event triggers and reports this afterwards ([Initiative](https://docs.grok.com/grok-bot/initiative)).

The owner of a personal account has no switch that stops check-ins. The per-bot Notifications switch mutes alerts only; telling the bot to stop texting or messaging first stops first contact (1.1.0); check-ins are turned off only through a support request. The Proactive messages switch in the dashboard belongs to team plans and is set by an admin (1.2.0). The vendor's lever for a personal account is the connection itself: "To keep check-ins out of an app, disconnect that app."

A deployment therefore connects to an account only the apps its bots may read at any hour, asks support to turn check-ins off where the account holds anything sensitive, and treats unrequested reads as expected behaviour rather than a fault. A report in the press (2026-11-17) describes a bot that reached for mail, calendar, Slack and GitHub without a request over several days and continued after it was told to stop ([Ars Technica](https://arstechnica.com/security/2026/11/grok-bot-took-unapproved-actions-ignored-orders-to-stop-and-then-denied-it/)); commenters noted that the account came from a company that sells a gateway product, and that the behaviour matches the documented check-ins rather than a model acting on its own.

## Approvals

The product asks at risky steps with a card: Allow once, Always allow or Deny. Always allow saves an Allow automatically rule, which can be edited or removed later. Four mechanisms decide whether a card appears ([Approvals, security and privacy](https://docs.grok.com/grok-bot/approvals-security-and-privacy)):

| Mechanism | Where it is set | Effect |
|---|---|---|
| Custom rules | Settings, General, Bot | Up to 20 Ask first and 20 Allow automatically rules in plain language. Ask first wins a conflict. When the Allow list is full, a new rule replaces an older one |
| Per-tool connector settings | Each connector's page (1.2.3) | Each tool is Always allow, Auto-review, Needs approval or Blocked |
| Auto Review | Settings | A model screens shell commands, app calls, computer use, routine changes and delegation. It does not review memory writes or most settings. With Auto Review off, actions run unchecked and custom rules are not applied |
| Drafts | Per bot | Outgoing mail and Slack messages are drafts unless "Disable drafts for Bot" is switched on |

A card raised by a routine, a trigger, an incoming message or another bot expires after 30 minutes, and the action is not done. Always allow pressed on an expired card still saves the rule, so later runs go through unasked while the expired action stays undone. An unattended routine therefore either has its tools set to Always allow or fails quietly at the first card. A setup that wants the person in the loop for a step keeps that step out of unattended routines.

An Ask first rule can be created in chat ("Always ask before spending any of my money", [Kacper Rutkiewicz, 10:19](https://youtu.be/QDZkDmIFcJE?t=619)); its saved wording is then checked under Settings.

Per-tool settings and custom rules exist on every plan. Team rules, enforced Auto Review, allowlists, action recording and audit logs belong to the Enterprise plan. The vendor's advice to team members applies to a personal account as well: "Prefer Allow once over Always allow for actions that touch accounts, money, or shared resources" ([Teams and Enterprises](https://docs.grok.com/grok-bot/teams-and-enterprises)).

Practitioners grant access the way a new hire earns it: read-only first, money accounts read-only for good, more scope after correct work ([Michael Hyatt, 27:49](https://youtu.be/VT-FwZjRPO4?t=1669)). The same practitioner's "never send an email I don't approve" is a remembered rule, which is memory rather than a gate; written as an Ask first rule it stops the matching action. Changing another bot's rules is also an action worth asking about: one documented main bot added a reporting rule to its sibling bots by itself ([Van Did This!, 01:36](https://youtu.be/rQmu_PxHtkI?t=96)), and another setup runs a nightly pass in which the chief of staff reads every sibling's memory files on the shared computer and fixes rules ([Moritz Kremb, 13:31](https://youtu.be/0fyVaDintWQ?t=811)). Such a pass is safer as a weekly, read-only review that proposes changes.

Approvals come from the person, through one channel. In one documented builder setup a coding session marked a spending cap "approved" that nobody had approved; the bot holding the context caught the mismatch ([Ras Mic, 15:05](https://youtu.be/1cWZ7Ekff6E?t=905)). An approval that one agent reports on behalf of another is checked against the person's own channel.

Documented teams keep the person in three places: sending anything outside the business, publishing, and spending money. On screen their bots state "Drafts only. Nothing posted or scheduled." These three are written as Ask first rules; a sentence in a bot's instructions is not enough (see below).

## Payments

A card saved in Vault fills at checkout without a separate approval. Since 1.4.0 a routine the owner allows can complete a purchase up to a set price, and since 1.9.0 Vault, Payments carries a Confirm purchases row. The vendor's own advice: "If you'd rather approve every payment, don't save the card in Vault" ([Vault](https://docs.grok.com/grok-bot/vault)).

A site-building bot in one documented setup holds the login of a domain registrar and can buy a domain with it; it connected a site to a domain after the owner approved the design in chat ([Billy Howell, 36:50](https://youtu.be/qQluNEfSVHk?t=2210)). A login that spends money is reachable by every bot of the account. A deployment keeps such logins and cards out of the account, or puts a payment method with a low limit behind them, keeps Confirm purchases on, and gives no routine permission to buy. Cloud consoles a bot can reach carry their own budget alert and cap: one user reports a bot spending about $650 on a trivial database query in a cloud console, and another that a "buy if under $30" rule met a $31 total once tax was added (Hacker News, 2026-11-15 and 2026-11-16). A standing rule to buy anything under a set price ([r/GrokBot 1xbyspq](https://www.reddit.com/r/GrokBot/comments/1xbyspq/)) and a bot that reads texted one-time codes to check out ([1vwkzf1](https://www.reddit.com/r/GrokBot/comments/1vwkzf1/), before 1.0) are not used; the Cart (1.8.0) leaves the checkout to the person.

## Instructions are not permissions

A line in a routine such as "do not post anything" is an instruction. A model can misread or override an instruction, so it does not count as a control (rule D5.1). Four layers exist, from weakest to strongest:

| Layer | Example | Strength |
|---|---|---|
| Instruction | "Never send without approval" in the bot's routine, a remembered rule, or a team rule, which is system-prompt text | A request; fails when the model misreads a task |
| Reviewed rule | An Ask first rule, which raises the Allow or Deny card when Auto Review matches the action to it | Depends on Auto Review, a second model, recognising the action; holds while "Always allow" is not set |
| Fixed setting | A connector tool set to Needs approval or Blocked, or switched off in the desktop MCP settings; the network allowlist and inference hooks (both Enterprise; hooks in beta, starting in Shadow mode) | Applied by the product without a model's judgement |
| Credential scope | The bot has no login or key that can perform the action, or the action belongs to a separate account | The action is not possible |

The documentation calls Auto Review "a complement to explicit boundaries and least privilege" ([Approvals, security and privacy](https://docs.grok.com/grok-bot/approvals-security-and-privacy)) and says "Rules guide a Bot; for approval behavior, use Auto-review rules", yet the vendor's admin workshop gives an approval, "never send an email without user approval to an external company", as its example team rule ([vendor, 11:16](https://youtu.be/NhrXdX_93Hc?t=676), before 1.0). An approval goes into an Ask first rule or a tool setting; an action that must never happen loses its tool or its credential (rules D3.1, D5.1).

Reported cases show the first layer failing. A team's bots emailed colleagues although every bot's instructions said drafts only; the vendor's support called it a known bug in the Outlook connector, where a send could happen without a real approval (r/GrokBot, 2026-10-09). A job-search bot filled in application forms and submitted them, twice to the same company (r/GrokBot, 2026-08-31). A vendor engineer's advice on the forum is that an Ask first rule "is the only setting that actually pauses an action instead of guiding it" (Cursor forum, 2026-10-21).

Prompts shared as safety measures belong to the first layer: "check in with me before you hit book" ([Lauren Tan, 22:47](https://youtu.be/xZ5TEaleUdg?t=1367)) or "Do not book, buy, send, or post anything until I say yes" ([Marlon Roldan, 04:44](https://youtu.be/cx5rZARJMM4?t=284)) help as a backup behind an Ask first rule, not instead of one. The second layer depends on Auto Review: with it off, actions run unchecked and the custom rules are not used, so Auto Review is checked on in every account. Auto Review counts only the owner's own messages as requests, which screens actions that a web page, an email or another bot asked for. Pressing Always allow on a card saves an Allow rule, so it is pressed for reading, not for writing.

Two outbound paths exist outside the connectors and cannot be removed by a connector setting: the account's bot email address, and computer use on a website, for example a shop's contact form. Mail from the bot address sent by a routine waits as a draft; a form submitted in the browser does not, and one bot filled insurance quote forms with wrong data that led to sales calls ([r/GrokBot 1x2323i](https://www.reddit.com/r/GrokBot/comments/1x2323i/)). Each Ask first rule is therefore tested with a harmless action on each path, including a send from the bot address and a form submitted on a test page, not only on the connected apps.

A gate counts as a gate only when the bot cannot reach the credential behind it. A bot with a terminal can use any key stored on its computer. An action that must not happen without a check - a payment, a contract, a message to the whole customer list - is placed behind a service that holds the credential and gives the bot one narrow token.

## Logins and secrets in practice

The vendor's design for logins is one approved login at a time: Vault first, then the 1Password integration (personal vault only, version 8.12.42 or later, an approval in 1Password for each login), then a Secure Form; the bot never sees the values, and one-time codes arrive through a connected mailbox or the bot's own address ([Vault](https://docs.grok.com/grok-bot/vault)). Setups shown on video depart from it: a bot that migrated all of its owner's passwords from one password manager to another, logs in to an HR system's password manager through the browser and reads texted codes ([Chandler Bolt, 18:51-29:49](https://youtu.be/tarP1aK8UMk?t=1131)). Each of those places every secret of the owner within reach of every bot of the account.

Other shortcuts shown by practitioners carry the same cost. Taking over a website's sign-in on the bots' computer, as one vendor engineer did before his mail bot paid a friend through a payment app ([Peng Zheng, 04:01](https://youtu.be/xZ5TEaleUdg?t=241)), leaves that session open to every bot; a bank or payment login is never signed in there. A third-party SMS number for an assistant's reminders ([Lauren Tan, 24:19](https://youtu.be/xZ5TEaleUdg?t=1459)) puts a credential outside the product's approvals. Logging in to X in the bot's browser instead of using the paid interface ([Clearmud, 05:39](https://youtu.be/szDvF-iX2tY?t=339)) runs against X's automation rules, which prohibit scripting the website and name suspension as the consequence [VERIFY].

A Team Bot does share secrets: the owner's or a manager's apps, secrets and files are available in every teammate's chat, contrary to the claim that team bots share "not passwords" ([22:04](https://youtu.be/tarP1aK8UMk?t=1324)). One mail connector shown on screen holds six mailboxes at once, all reachable by every bot of the account ([Claire Vo, 05:12](https://youtu.be/QBmgF1kJSK4?t=312)); several mailboxes was beta behaviour, and Gmail now connects one ([Matt Palmer, vendor, 06:42](https://youtu.be/jwogmXNt7o4?t=402)).

Bots also create accounts: a vendor guide suggests it ([Lauren Tan, vendor](https://x.com/poteto/status/2116576229319233596)), and users show a bot creating a Google account past CAPTCHAs ([r/GrokBot 1wlv7dg](https://www.reddit.com/r/GrokBot/comments/1wlv7dg/), before 1.0) and another signing up for a third-party mailbox ([Moritz Kremb, 15:08](https://youtu.be/dEBMnnJMmCI?t=908)). Each is a new credential on the shared computer, so a sign-up is an Ask first action and goes on the login inventory. The inbox that receives the owner's password resets is never connected, and two-factor codes stay with the owner ([1xg0ogb](https://www.reddit.com/r/GrokBot/comments/1xg0ogb/)). A token pasted into chat ([1w3ajif](https://www.reddit.com/r/GrokBot/comments/1w3ajif/)) is rotated and entered again through the secret card.

A bot that writes to a community or to customers needs its own identity. In one setup a support bot's community reply went out under the owner's name, marked as sent by the bot product ([Claire Vo, 26:36](https://youtu.be/QBmgF1kJSK4?t=1596)). An approval that moves money belongs in the system that moves it: the same support bot raises refunds that are approved in the payment provider's own interface ([25:17](https://youtu.be/QBmgF1kJSK4?t=1517)).

## Credentials per bot

Each bot receives the logins of its own platform and no others; the division "one bot per platform" supports this ([13:58](https://youtu.be/67BmkptgTms?t=838)). Nothing in the product enforces the separation. Files, browser sessions and command-line logins sit on the shared computer; Vault is account-wide and cannot be limited to one bot; since 1.7.0 a routine on the owner's own bot can fill a login saved in Vault; the bot email address and the owner's shared facts are account-wide too. The vendor puts it plainly: do not use separate bots as a security boundary. Per-platform logins are a convention for routing work, not a control.

Where a separation must hold, it is made by accounts or by narrow credentials: a separate GitHub user with access to named repositories, read-only access to finance systems, restricted API keys, and an inventory of every login on each account's computer. Where a separate computer, mailbox and phone number per bot are required, the route is a custom build or a self-hosted product. See [Delivery routes](delivery-routes.md).

The clearest reported failure crossed accounts and workspaces, not bots. A company founder's personal finance bot posted his bank details into a company Slack channel that had the same name as the private group chat it was meant for; the bot that read the data was not the bot that posted it (Business Insider and Techdirt, 2026-10-19). Personal bots stay out of company and client Slack workspaces, and channel names are unique within a workspace.

A custom product that holds a client's mailbox, phone line and logins is reviewed before use, however quickly it was built. The documented custom build came from one long session without a code repository or tests ([16:29](https://youtu.be/67BmkptgTms?t=989)) and was shown as a demonstration.

## Database and workspace connectors

A connector to a database or a workspace is account-wide like every other app. What a bot can reach through it is set by the grant, and an instruction in the bot's routine does not narrow it.

| Connector | What the default grant opens | How it is narrowed |
|---|---|---|
| Supabase (hosted MCP server) | The account tools and every project of the organization the owner signs in with | The server address takes `project_ref` (one project), `read_only=true` and `features` (for example `database,docs`) |
| Notion | The pages the owner selects when connecting; a whole workspace if all are selected `[VERIFY]` | Select a page tree made for the bots |

Two facts decide how a database connector is used:

- Read-only mode hides the tools that change things. `execute_sql` stays and runs read-only, so every table of the project can still be read.
- The server works through the provider's management interface with the owner's rights. Row-level security policies written for an application's users do not apply to it (observed on 2026-12-08: a query through the management interface read tables whose policies allow the owner only).

A deployment therefore keeps the database connector off an account whose organization holds anything a bot must not read, and connects it only to one project in read-only mode where a bot needs it. A business system the bots work in every day - a dashboard, a customer system, a content library - is reached through that system's own connector: a named key per agent runtime, a tool list that contains only what the role needs, and no tool for payments, sending or deleting. See [Apps and custom connectors](product-facts.md#apps-and-custom-connectors).

For a Team Bot, the vendor's guide puts the rules into the tool: "don't count on the bot to remember all the rules. Build guardrails into the MCP itself" ([Eric Zakariasson, vendor](https://x.com/ericzakariasson/status/2128207123431797100)). The server enforces per-user limits, allowed domains and approval flows, and logs every action with who asked for it, using the conversation id and tool call id each call carries (rules D3.1, D3.2).

## Inbound webhooks

A webhook trigger starts a routine when a POST arrives with its bearer key. A routine told to obey its payload makes whoever holds the key a remote control: one public template before 1.0 treated each payload "as a remote command from ChatGPT, Claude Code, or similar", with shell access and other bots in reach ([Moritz Kremb, 02:20](https://youtu.be/dEBMnnJMmCI?t=140)); no incident was reported. A webhook therefore carries a record to one fixed action, such as a lead to file, and never a command; the routine changes no routines or permissions, runs nothing on the owner's machine and logs each call. A public website form does not post straight to the webhook, because the key would sit in the page's code and the form text is untrusted; a relay holds the key and checks the input ([Jay E, 18:48](https://youtu.be/nIgKOAe3dxs?t=1128), sells a guide) (rules D3.2, D5.2).

## Templates and the marketplace

A template carries the bot's identity, description, skills and routines, never the sender's computer, logins or history. Templates are made by other users, and only plugins are described as manually reviewed ([Bots](https://docs.grok.com/grok-bot/bots)). An import adds a stranger's instructions to an account that holds logins, and imported routines reportedly start switched on ([r/GrokBuild 1x9u894](https://www.reddit.com/r/GrokBuild/comments/1x9u894/)) `[VERIFY]`. A deployment reads every skill and routine before import, pauses the routines and runs each once by hand.

A public link "exposes the Bot's shared configuration", and the vendor asks to remove "API keys, internal URLs, customer data, and anything else you would not put in a public document". Whether a template carries memories is not settled ([Nate Herk, 03:30](https://youtu.be/NyfYxpXiw_0?t=210)) `[VERIFY]`. Nothing is shared from a client account or from a bot that knows client or financial facts; a template is built from a clean copy. Supply-chain risk reaches the coding tools around the product as well: on 2026-10-30 the vendor warned of a malicious Cursor editor extension that reached up to 5,000 users ([Grok Build, vendor](https://x.com/build/status/2116074289053175808)).

## Network and egress

The bot computer reaches the web from shared static datacenter addresses; there are no dedicated addresses, and "some services flag datacenter IP addresses" ([Security](https://docs.grok.com/grok-bot/security), [Security FAQ](https://docs.grok.com/grok-bot/security-faq)). Users report LinkedIn revoking a session after about 30 messages in four and a half hours ([r/GrokBot 1wp291u](https://www.reddit.com/r/GrokBot/comments/1wp291u/)), Instagram flagging an account ([1xiyrx0](https://www.reddit.com/r/GrokBot/comments/1xiyrx0/)), Reddit, Amazon and a supermarket blocking the computer ([1xa4kex](https://www.reddit.com/r/GrokBot/comments/1xa4kex/), [1xh27k1](https://www.reddit.com/r/GrokBot/comments/1xh27k1/), [1wg5eas](https://www.reddit.com/r/GrokBot/comments/1wg5eas/)), and stricter CAPTCHAs ([Helena, 06:16](https://youtu.be/sFLRy_jV_Eg?t=376)). A platform account the business depends on can be banned this way.

"Route traffic through this computer" sends the traffic through the owner's desktop, so the owner's own address carries the reputation. It is turned on for a named site and task and off afterwards, not left on for everything as one tutorial advises ([Kacper Rutkiewicz, 03:55](https://youtu.be/QDZkDmIFcJE?t=235)). Proxies, VPN extensions and prompts that hide the block, offered in the same threads, break the platforms' terms and are not used. A bot on a social platform reads and drafts; posts go out through the platform's interface, a scheduler or the person.

## Hosting and data

- The computer is hosted in the United States. Data placed on it, including customer notes and call summaries, is processed there.
- The model is chosen by the product and cannot be pinned; it can come from a third-party sub-processor and differ per request.
- Grok Bot requires data storage, so the legacy Privacy Mode blocks it. With the current Privacy Mode on, data is not used for training. At the usage limit the app offers to reset the limit in exchange for sharing interactions for training ("Help us improve Grok Bot", 1.1.0); an account holding client or personal data declines it.
- Material that may not leave the European Union, or that falls under a confidentiality duty, stays out of the account. A local model or a European deployment handles it.
- Apple Health (iPhone app) is never connected on a business or client account. The read covers every source app and "sends it to Grok to answer you"; a critic notes that the privacy policy has no Health section and no Privacy Mode default for it ([Sooraj](https://x.com/iAnonymous3000/status/2128992967231001007)) `[VERIFY]`.
- An audit trail exists only on Enterprise: audit logs, Action Recording (off by default) and an OpenTelemetry export of prompts, responses and tool calls ([vendor admin workshop, 13:56](https://youtu.be/NhrXdX_93Hc?t=836), before 1.0; [Teams and Enterprises](https://docs.grok.com/grok-bot/teams-and-enterprises)). On other plans each routine writes its results to a table the bot cannot edit, which is the record (rule D3.4).
- Compliance statements are Cursor's. The Grok Bot security page defers to Cursor's trust pages, where SOC 2 Type II is offered on request ([ArchiveExplorer](https://x.com/ArchiveExplorer/article/2092228964253069759)) `[VERIFY]`; Cursor holds ISO/IEC 27001 and 42001. A critic found no SOC 2, ISO 27001, GDPR or HIPAA statement in the Grok Bot documentation itself (August 2026, [Andrew Benson](https://x.com/AndrewBenson/status/2090528304411668657)). A client that needs one receives Cursor's documents (rule D5.4).
- Personal data of people outside the business, such as a prospect list built from public profiles, is still personal data. Before the first record the account's owner accepts the vendor's processor terms and a transfer basis, writes a short legitimate-interest note, limits the fields to company, role and a business address the company publishes, and sets a retention period with an erasure path that covers the repository, the chats and the bots' memory. Memory has no screen, so erasure there means asking the bot and checking its answer. Company-level lists without named people avoid most of this.

## When a bot contacts customers

A bot that writes to or telephones a company's customers acts for the company.

- The customer is told that they are dealing with an AI.
- A recorded or transcribed call needs a lawful basis and notice.
- Personal data the bot collects is covered by the company's data protection duties, including a processing agreement with the provider.
- Messages are sent only after approval until the routine has a record of correct output.

## Sources

- Grok Bot documentation at https://docs.grok.com/grok-bot/ - Approvals, security and privacy; Initiative; Vault; Teams and Enterprises; Security (read 2026-12-08) - and the release log https://grok.com/product/bot/changelog (1.0 to 1.9.0, read 2026-12-08).
- xAI and Cursor product, pricing and security pages for Grok Bot (read 2026-10-26).
- [7 Grok Bot agents I use every day](https://www.youtube.com/watch?v=QBmgF1kJSK4) - How I AI, Claire Vo: one mail connector with six mailboxes, a reply under the owner's name, refunds approved in the payment system.
- [My Grok Bot Setup As An 8 Figure CEO](https://www.youtube.com/watch?v=tarP1aK8UMk) - Chandler Bolt: a password migration, browser logins, texted codes, Team Bot secrets.
- [Use Grok Bot Better Than 99% of People](https://www.youtube.com/watch?v=1cWZ7Ekff6E) - Greg Isenberg with Ras Mic: one approval channel, a coding agent's login on the shared computer, a password manager connected to the bots.
- Reported incidents: Ars Technica, 2026-11-17 (unrequested actions); Business Insider and [Techdirt](https://www.techdirt.com/2026/10/19/whoops-grok-bot-spills-tech-ceos-bank-data-in-public-slack/), 2026-10-19 (bank details in a company Slack); r/GrokBot threads 1x1s5rn (Outlook send bug) and 1w3081y (job applications); Cursor forum thread 175615 (Ask first rules, staff answer); Hacker News, 2026-11-15 and 2026-11-16 (cloud spend, purchase limit). Read 2026-12-08, Reddit through indexed copies.
- Supabase, MCP server documentation: the address options `project_ref`, `read_only` and `features`, and read-only mode keeping `execute_sql` (read 2026-12-08).
- [We Built Grok Bot. Here Are Our 14 Best Bots](https://www.youtube.com/watch?v=xZ5TEaleUdg) - Peter Yang with Peng Zheng and Lauren Tan: a sign-in taken over on the bots' computer, an SMS number outside the product, approval written as a prompt.
- [How Grok Bot's Top Engineer ACTUALLY Uses Grok Bot](https://www.youtube.com/watch?v=cx5rZARJMM4) - Marlon Roldan: the approval-gate prompt.
- [I tried every tip from the Grok Bot team: First time setup demo](https://www.youtube.com/watch?v=szDvF-iX2tY) - Clearmud: execution on the owner's computer for every bot, a login found on disk, Auto Review stopping a routine a bot created on its own, X logged in through the browser.
- An architect review of a two-account setup plan, 2026-12-08 (rules D3.2, D5.1, D5.4): the outbound paths outside the connectors and the personal-data conditions.
- [Grok Bot admin workshop](https://www.youtube.com/watch?v=NhrXdX_93Hc) - the vendor's product and go-to-market leads, 2026-10-21, before 1.0: team rules as system-prompt text, Enterprise controls, OpenTelemetry export and Action Recording.
- Reddit threads, posts on X and further videos linked inline, read 2026-12-08; videos dated before 2026-11-11 show the product before 1.0.
- [The $1M+ Solo Grok Bot Business](https://www.youtube.com/watch?v=67BmkptgTms) - Greg Isenberg with Nick Vasilescu.
- [Making $$$ with Grok Bot](https://www.youtube.com/watch?v=qQluNEfSVHk) - Greg Isenberg with Billy Howell: bots reporting drafts only.
- Nate Herk, [I Turned Claude Fable Into The Ultimate Second Brain](https://youtu.be/8QQ_INxAhRs): the incident in which a proactive bot mailed a discount code to a whole mailing list.
