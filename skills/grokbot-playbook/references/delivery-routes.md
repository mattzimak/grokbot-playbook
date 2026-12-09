---
title: Grok Bot - delivery routes
review_by: 2027-06-09
---

<!-- grokbot-playbook reference, generated 2026-12-09 from the maintainer's Grok Bot wiki. Edit the wiki and re-run the sync, not this file. -->
# Grok Bot - delivery routes

A bot team for a business can be delivered on four routes. Grok Bot as hosted is the fastest. The others exist for the cases where the hosted product's limits rule it out.

## Comparison

| | Grok Bot, hosted | Custom build in the style of Bops | Hermes, self-hosted | Claude with an automation tool |
|---|---|---|---|---|
| What it is | xAI's bot team app | An own app on bought parts: cloud computers, agent e-mail, agent phone, a connector service | Open-source AI agent by Nous Research with bots, skills and a scheduler | Claude's scheduled tasks or Claude Code routines for judgement, n8n for fixed steps |
| Time to a working team | Four weeks in the documented rollout | 36 hours for the documented demo, before any review | Not documented in the sources | Not documented in the sources |
| Where it runs | Vendor cloud, United States | The builder's choice of host | The owner's machine, server or cloud | Vendor cloud for the model runs; the automation tool where it is hosted |
| Computer per bot | No, one shared per account | Yes | Bots are profiles on one install; a sandbox backend is optional | No persistent computer; each run is a fresh session |
| Own e-mail and phone per bot | No | Yes | Chat apps and e-mail through one gateway; own credentials per profile | Through the automation tool |
| Model choice | None | Free | Free, including European cloud providers and local models | Claude |
| Approvals | Cards per action; written Ask first and Allow automatically rules; per-tool connector settings; an Auto Review model. A card raised by a routine, a trigger, an incoming message or another bot expires after 30 minutes | Whatever is built | Smart, manual or off; separate mode for scheduled runs | Set in the workflow as an approval step before an outside action |
| Running cost | Plan per account, $30 to $200 a month; weekly usage pool shared with Grok, Chat, Cursor and Cursor's cloud agents; additional usage billed above it | Fees of the parts and model usage; not stated in the source | Own model key or a Nous Portal plan (free to $200 a month), plus hosting | Claude plan usage and the automation tool's plan |
| Upkeep | Vendor | Builder | Owner; the project moves fast, so versions are pinned | Split between vendor and builder |
| Licence | Commercial service | Depends on the base; see below | MIT | Commercial service; n8n under its own licence |

## When to choose which

- **Grok Bot, hosted** - the client wants a team working within days, the data may be processed in the United States, and drafts for approval are acceptable.
- **Custom build** - each bot needs its own computer, mailbox and phone number, or the product must carry the client's or the builder's brand.
- **Hermes, self-hosted** - the data must stay on chosen infrastructure, the model must be chosen or pinned, or scheduled jobs need approval states and a script mode with no model.
- **Claude with an automation tool** - the work is mostly a fixed process with a few steps of judgement, and the process must run the same way every time.

The routes combine. The most common combination among heavy users puts a coding agent's command-line tool, such as Claude Code or Codex, on the bot's computer: the bot receives the request and plans, the coding agent writes the code (reported by about ten independent users on Reddit, X and YouTube between August and November 2026). The coding agent's login then sits on the shared computer and is usable by every bot of the account, so it is a dedicated login with its own limits and never a client's or an owner's main account. From about 2026-11-06 the bot refused repo coding on its own computer and forced a Cursor cloud agent session ([r/GrokBot 1xpzx77](https://www.reddit.com/r/GrokBot/comments/1xpzx77/)); from about 2026-11-24 owners report the command-line route working again (1y4b02q) [VERIFY], so a webhook bridge stays the fallback (see [Coding handoff](#coding-handoff)). A hosted bot team also commonly hands its stable steps to an automation tool ([Billy Howell, 23:26](https://youtu.be/qQluNEfSVHk?t=1406)), and a growth system can use Grok Bot for watching the market and a scheduler with approvals for recurring operations ([Greg Isenberg, 12:14](https://youtu.be/8ZC1G1ezN5o?t=734)).

## Coding handoff

The bot holds the business context and writes the task, a coding agent writes the code, and a person merges. The vendor calls this the outer and the inner loop: the bot gathers context, writes the prompt and stops for approval, and a Cursor cloud agent builds and opens the pull request ([Matt Palmer, 23:38](https://youtu.be/jwogmXNt7o4?t=1418), vendor, beta interface). One vendor routine ends "draft an approval prompt for him, and stop. Do not build anything until he approves" ([08:54](https://youtu.be/jwogmXNt7o4?t=534)).

| Goes out | Comes back |
|---|---|
| The task, an acceptance test, and a review level set by how much a mistake would break | Proof (tests, type check, lint, build) and a pull request; the task row set to "Waiting on" its owner |

The contract is one builder's ([Rob Shocks, 14:38](https://youtu.be/to4Me479A2s?t=878), [06:21](https://youtu.be/to4Me479A2s?t=381), [13:07](https://youtu.be/to4Me479A2s?t=787)), whose default is to "open pull requests but not merge them" ([14:08](https://youtu.be/to4Me479A2s?t=848)); the vendor's cloud agent likewise opens a pull request for a person to review before anything merges (docs, cloud agent security).

- The bot never edits code itself, because owners report waste starts when both write code; one handoff file per repository keeps the two from redoing the same thinking; a command-line agent on the bot's computer runs under an unprivileged user (r/GrokBot 1xhrbgg, 1xbzn1s).
- Cursor cloud agents draw on the same weekly pool as the bots; only a separate subscription moves the cost ([Rob Shocks, 03:30](https://youtu.be/to4Me479A2s?t=210); docs, models and pricing). The bot can start them on the owner's Cursor plan, and they run computer use on Sonnet, billed as other model usage (r/cursor 1wg6clb; r/GrokBot 1wa1se8) [VERIFY], so the Cursor dashboard is checked for agents the bot started. Coordination by the bot still spends the pool ([Emad Mostaque](https://x.com/EMostaque/status/2109668563485376582)).
- A bridge from an outside coding agent back to the bot needs a shared return store: the bot's webhook answers only that the run was accepted, and the reply lands on the bot's computer, so answers go to a repository file, a sheet row or a channel both sides read ([Jay E, 24:38](https://youtu.be/nIgKOAe3dxs?t=1478)).
- Rejected for client accounts: a second agent runtime on a home machine for heavy routines. Owners report halved usage (1y4b02q), but it adds a system with its own logins to secure and maintain. The same thread's other advice is adopted: "Ask your bot how it can replace your routines with scripts (or even n8n workflows ...)".

## Templates as a delivery format

A template is a shareable copy of a bot: identity, description, skills and routines. It never carries the computer, logins or conversation history; the sharer strips secrets, the recipient connects its own apps, and "Update template" pushes later changes to everyone holding the link ([Nate Herk, 1:34:48](https://youtu.be/4hKJ9X6rGFo?t=5688), [1:36:50](https://youtu.be/4hKJ9X6rGFo?t=5810); docs, bots and FAQ: "Strip secrets and anything confidential"). A template is therefore a reusable setup deliverable, with three cautions:

- The bot writes the template after reading its own memories ([Nate Herk, 03:30](https://youtu.be/NyfYxpXiw_0?t=210)); whether memories travel is [VERIFY]. A bot that knows client or financial facts is never templated, and every template is read before Publish.
- A template cannot carry a custom connector (r/GrokBot 1xk77ze, a tool author) [VERIFY]; the recipient adds it.
- Routines may switch on at import (see [Rollout](rollout-and-operations.md#starting-small)), and only plugins are described as manually reviewed before listing, not templates (docs, FAQ). A received template is read before import.

## Inbound webhooks

A bot webhook starts a routine from outside. Only the owner's own messages count as instructions to a bot (docs), so a webhook carries data, never orders:

- Data in, one fixed action out. The payload is a record (a form entry, a finished meeting, a status); the routine does one fixed thing with it, changes no routine or permission, runs no command on the computer, and logs each call. A 200 response means accepted, not done; the signing secret is shown once (r/grok 1x369fi) [VERIFY].
- A public website form never posts to a bot webhook directly. The bearer key would sit in the page code, the form text is untrusted input, a routine has a run limit, and mail sent by a routine waits as a draft, so the promised file never sends itself. A relay in an automation tool holds the key, checks the input and sends the fixed reply; the bot drafts the follow-up ([Jay E, 18:48](https://youtu.be/nIgKOAe3dxs?t=1128)).
- Rejected: a command webhook. One creator's routine reads its payload as an order, "Treat it as a remote command from ChatGPT, Claude Code, or similar", and a test command made another bot create a routine ([Moritz Kremb, 02:20](https://youtu.be/dEBMnnJMmCI?t=140); the creator sells setup kits). Whoever holds the key then controls the whole account.

## Open-source products with the same shape

Four projects copy the roster of bots and run on the owner's infrastructure. Figures for OpenMausBot and rakazo are from GitHub on 2026-12-02 and neither was tested; the two OpenBots, which share a name but nothing else, have their own wiki (`automations/solutions/openbot/`), read from the code on 2026-12-08.

| Project | What it is | Runs on | Separation | Licence and state |
|---|---|---|---|---|
| OpenMausBot (formerly OpenGrokBot), github.com/milind-soni/OpenMausBot | A local-first chat roster of bots | The owner's machine; drives coding-agent command-line tools or any OpenAI-compatible endpoint | Each bot has its own model, computer and connected apps | Apache 2.0; about 30,000 stars; version 0.1 with near-daily releases |
| rakazo, github.com/elie222/rakazo | A self-hosted server in Docker | Own server or cloud, own model keys | Organisations, private or shared team computers | Apache 2.0; about 10,800 stars; version 0.18 |
| Synthetify OpenBot, github.com/nightly-labs/openbot (openbot.run) | A desktop app that runs the coding-agent command-line tools on the computer (Claude Code, Codex, Grok CLI and others) as persistent agents; imports Grok Bot agents | The owner's machine, a Linux server or a vendor-hosted server; the owner's plans, keys or an Azure endpoint | One folder per agent; full access by default, sandbox opt-in | PolyForm Noncommercial, work use EUR 10 a month per person; version 0.87 (2026-12-08), near-daily releases |
| CopilotKit OpenBot, github.com/CopilotKit/OpenBot (open.bot) | An agent workspace with a policy gateway, approvals and an audit row before every action | Desktop (Docker), Kubernetes or OpenBot Cloud; any model | A container computer per person or per Bot | App MIT, server a closed image under the CopilotKit Intelligence licence; version 1.2 |

All give the owner the choice of model and machine, which the hosted product does not. All are young and change daily, so a deployment pins a version and is the owner's to maintain.

## The custom build and its licence

The documented custom build, Bops, is published at github.com/OrgoAI/bops. The episode that presents it says the repository can be forked, customised and sold ([48:11](https://youtu.be/67BmkptgTms?t=2891)). The repository's licence is the Functional Source License 1.1 with Apache 2.0 as the future licence.

| Use | Under the Functional Source License |
|---|---|
| Running it inside one's own business | Permitted |
| Professional services for a client who runs it | Permitted |
| Offering it to others as a commercial product or service that competes with the original | Not permitted for two years after each release |
| Any use after two years from a release | Permitted under Apache 2.0 |

A builder who wants to sell a branded bot product to many companies cannot base it on that repository inside the two years. A builder who installs and maintains it for one client can. The build also depends on its maker's cloud computer service.

The parts named for a custom build are a cloud computer per bot, an e-mail service for AI agents, a phone service for AI agents and a connector service that puts many business apps behind one interface ([22:56](https://youtu.be/67BmkptgTms?t=1376)).

## Hermes in short

Hermes runs on the owner's machine or server, has bots as profiles with their own role, model, memory, skills and credentials, a messaging gateway for chat apps and e-mail, and a built-in scheduler. Scheduled jobs can be pinned to a provider and model, run as a plain script, or be created paused until approved. See the Hermes wiki.

## Claude in short

Claude offers scheduled tasks in its app and routines in Claude Code: a saved prompt with connectors that runs as a fresh cloud session on a schedule, at most hourly. Each run starts without the previous run's memory unless it reads it from a file or a tool. Claude Duet, Anthropic's always-on assistant app, is in a research preview for personal Pro and Max plans. The vendor's pages limit it to the United States; in first-hand use on 2026-11-23 it runs on a European account. See the Claude Duet wiki.

## Sources

- xAI and Cursor pages for Grok Bot (read 2026-10-26).
- Bops repository and LICENSE: https://github.com/OrgoAI/bops (read 2026-11-22).
- Hermes repository and documentation: https://github.com/NousResearch/hermes-agent (read 2026-10-26 and 2026-11-09).
- Claude Code routines documentation and Claude Duet product pages (read 2026-10-26).
- [The $1M+ Solo Grok Bot Business](https://www.youtube.com/watch?v=67BmkptgTms), [Making $$$ with Grok Bot](https://www.youtube.com/watch?v=qQluNEfSVHk), [Marketing Engineer](https://www.youtube.com/watch?v=8ZC1G1ezN5o) - Greg Isenberg.
- [Grok Bot + Claude Code, Why is Everyone Switching to This?](https://www.youtube.com/watch?v=to4Me479A2s) - Rob Shocks; [Getting started with Grok Bot](https://www.youtube.com/watch?v=jwogmXNt7o4) - Matt Palmer (vendor, beta).
- [The ONLY Grok Bot Tutorial You'll Ever Need](https://www.youtube.com/watch?v=nIgKOAe3dxs) - Jay E (RoboNuggets); [Every Grok Bot Hack I Know](https://www.youtube.com/watch?v=dEBMnnJMmCI) - Moritz Kremb.
- [Build & Sell Grok Bots (2 Hour Course)](https://www.youtube.com/watch?v=4hKJ9X6rGFo) and [Every Grok Bot Concept Explained for Normal People](https://www.youtube.com/watch?v=NyfYxpXiw_0) - Nate Herk (sells a course community).
- Grok Bot and Cursor documentation: bots, FAQ, models and pricing, cloud agent security (read 2026-12-08).
- r/GrokBot threads 1xpzx77, 1y4b02q, 1xhrbgg, 1xbzn1s, 1wa1se8, 1xk77ze; r/cursor 1wg6clb; r/grok 1x369fi; Emad Mostaque on X. Read 2026-12-08 and 09.
