---
name: grokbot-playbook
description: Unofficial field guide for designing, setting up and running a team of Grok Bot bots (xAI's always-on AI coworkers) for a business - one account per business, three to five bots each owning an outcome, Ask first approval rules tested on every outbound path, per-tool connector settings, routines on event triggers that report failures only, a daily usage budget, the disposable bot computer, templates and coding handoffs. 32 numbered rules with sources, product facts and limits, setup blueprints, a first-day checklist, a bot card template, a builder-bot approval brief and four documented use cases. Use when someone plans, builds, audits or troubleshoots a Grok Bot setup or asks "how should I set up Grok Bot", "which bots do I need", "how do approvals work", "why did my usage run out", "write a routine", "review my bot team", "brief the bot that builds my other bots", or whether Grok Bot fits a business at all.
argument-hint: "[question | review <path> | card <bot> | brief | checklist]"
allowed-tools: Bash("${CLAUDE_SKILL_DIR}/scripts/ref.sh" *)
---

# Grok Bot playbook

Arguments: `$ARGUMENTS`

Grok Bot is xAI's app for running a team of AI coworkers: an account holds a few bots, each with one job and its own memory, sharing one always-on cloud computer, messaging each other and running routines on a schedule. This skill is the judgement for setting one up and running it for a business. It is unofficial and not affiliated with xAI. The facts were checked against the vendor documentation (docs.grok.com), the release log up to 1.9.0, practitioner videos and user reports on **2026-12-09**.

One principle decides most questions: **instructions are requests, settings are gates.** A sentence in a bot's instructions ("drafts only", "never send") is remembered text a bot can forget or misread. What must never happen without a person is an Ask first rule, a per-tool connector setting, a narrow credential or a separate account, tested before anything depends on it.

## How to work

1. **Load only what the question needs**, through `"${CLAUDE_SKILL_DIR}/scripts/ref.sh"` (it prints from the skill's own folder and needs no read permission):
   - one rule in full with its evidence: `"${CLAUDE_SKILL_DIR}/scripts/ref.sh" rule 14 27`
   - one fact across every reference: `"${CLAUDE_SKILL_DIR}/scripts/ref.sh" find expire`
   - a whole topic: `"${CLAUDE_SKILL_DIR}/scripts/ref.sh" security`, one file per call, because the long references run to 30-40 KB each.

   If that command is not allowed, read `${CLAUDE_SKILL_DIR}/references/<file>` directly.
2. **Answer by rule number** from the list below, and carry the evidence the reference gives (a vendor doc page, a video timestamp, a user thread). Keep every `[VERIFY]` mark: it means one report, not a confirmed fact.
3. **Date every product fact.** Settings, limits, prices and features change every few days. Say "as of 2026-12-09" for anything about the product, and when the answer depends on it, check docs.grok.com or the release log before stating it. Never describe a setting the references do not name; bots themselves have described features that do not exist.
4. **Gate before convenience.** When a question is about safety, money, sending or deleting, the answer is a setting plus a test, never a better instruction.
5. **Keep the person's three places:** sending anything outside the business, publishing, and spending money stay with a person in every documented setup.

## References

| ref.sh name | File | Read when |
|---|---|---|
| `overview` | overview.md | What the product is, when it fits and when it does not, the page map |
| `rules` | best-practices.md | The 32 rules in full with evidence, and the practices adapted or rejected |
| `facts` | product-facts.md | Accounts, the computer, bots and memory, initiative, routines and triggers, skills, approvals, Vault, connectors, the bot email address, group chats, Team Bots, plans and usage |
| `team` | team-design.md | The front door, roster size, bot vs skill vs routine, group chats, memory and long chats, the job spec, typical teams |
| `setup` | setup-blueprints.md | The owner's own account, a client business account, write access step by step, the four-week rollout, the first-day checklist |
| `security` | security-and-governance.md | The shared computer, check-ins, approvals, payments, instructions vs permissions, logins and secrets, credentials per bot, database connectors, webhooks, templates, egress, hosting and data, bots that contact customers |
| `rollout` | rollout-and-operations.md | The four weeks, the daily brief, cadence vs the usage limit, routine patterns, backups, billing hygiene, routines being best effort, a broken computer |
| `delivery` | delivery-routes.md | Grok Bot vs a custom build vs other agent products, the coding handoff, templates as a delivery format, inbound webhooks |
| `content` `growth` `newsletter` `smb` (`usecases` = all four) | use-case-*.md | Documented teams: content team, growth system, newsletter and directory, a bot team for a small business |
| `sources` | sources.md | Every vendor page, video and community thread behind the references |
| `brief` | assets/builder-bot-brief.md | The paste-ready approval brief for the bot that builds the other bots |
| `card` | assets/bot-card.md | The bot card and job spec template |

## The 32 rules in one line each

**Accounts**
1. One account per business or client; bots inside an account are not a boundary.
2. Never merge accounts; a completed unification is permanent.
3. Check which account is active before each session.
4. Privacy Mode on before the first bot; never trade data for usage.
5. Plan one tier above the expected need for the first month; move up a tier rather than buy additional usage; Auto Top-up off.

**Roster**
6. The primary bot is the front door; no extra chief-of-staff layer on top of it.
7. Three to five bots, each owning an outcome; a new bot only when work has its own sources, schedule or approval needs.
8. Every bot has a card: job, must-not, what belongs to other bots, when it stops and asks, when it wakes, where it reports, its voice.
9. Coding goes to a coding agent under a contract (task, acceptance test, review level, proof, pull request a person merges).

**Instructions and memory**
10. Hard rules stay under ten lines per bot, saved in that bot's own chat as standing rules.
11. One repository per account is the master copy of rules, cards, skills and notes; the bots cannot change their own rules.
12. Back up the setup; give a bloated bot a fresh start (handoff note, Duplicate, pause the original's routines) instead of arguing with it.
13. A coordinator writes the method into every handoff, and the handoff ends the exchange ("No reply needed").

**Approvals and credentials**
14. One short Ask first rule per action, each tested on every outbound path; Auto Review stays on.
15. Per-tool connector settings follow the role: reads Always allow, writes Needs approval, the rest Blocked.
16. Drafts stay on; no card in Vault; no routine may buy; budget caps on every reachable console.
17. Narrow credentials only, and a written list of every login on the bot's computer.
18. Connect only what the bots may read at any hour; check-ins read connected apps unasked.
19. Bots get their own mailbox; the mailbox that receives password resets is never connected.
20. Personal bots never join a company or client workspace; business bots have their own identity.

**Routines and cost**
21. Events before polling, with the five event failures handled (duplicate, storm, self-trigger, missing context, silent stop).
22. Report failures, not roll calls, with proof read back from the destination.
23. Anything critical runs outside the bot, in an automation tool with alerting that calls the bot for judgement.
24. Interfaces before clicking; computer use only where no API or connector exists.
25. A routine's instruction is a short spec: goal, sources, exact destination, rules that must not drift, failure handling, one-line report; stop after the same error twice.
26. Routine output goes to a table, not the chat.
27. Notifications on for every bot that runs routines; their approval cards expire after 30 minutes.
28. A monthly audit that starts from the measured usage chart (By Bot, By source).
29. A daily usage budget of a seventh of the week, about 14 percent; setup starts early in a fresh week.

**The computer, the browser and templates**
30. Anything on the bot's computer is disposable; scripts, schedules and the login list live in the repository.
31. No important account in the bot's browser, and one login per platform; the bot reads and drafts, an interface or a person posts.
32. Templates are read before import, with their routines off until each has run once by hand.

## Workflows

### Does Grok Bot fit this business?

Load `overview` and `delivery`. It fits recurring work with judgement in it (research, drafting, monitoring, follow-up), an owner who directs from a phone and accepts drafts for approval, and one project or function per account. It does not fit when data may not leave the EU (the computer is hosted in the US), when bots must be isolated from each other, when bots must work inside important accounts from their own browser, when a step must run the same way every time (a script or automation tool), or when a specific model is required. Answer with the fit, the misfit, and the route the delivery reference recommends instead.

### Design a team

1. Load `team` (and `usecases` if the business resembles one of them).
2. Start from the primary bot as the front door. List the outcomes the owner wants, then give each outcome to one bot; tool work becomes skills, anything on a timer becomes a routine of the bot that owns the work.
3. Stop at three to five bots. Name, for each shared destination (calendar, CRM, sheet), the one bot that writes to it.
4. Write a card per bot from `card`, with a job spec for every bot that runs unattended.
5. Give the order of introduction: one bot's first task must work once before the next bot is created, and the next bot is unlocked by written measures (drafts used, edited or discarded, errors, usage per run).

### First-day setup

Load `setup`. Walk the owner through the first-day checklist in order and mark each item done or open. Use Blueprint A for the owner's own account and Blueprint B for a client business account (owned and paid by that business, its own sign-in identity). Setup starts early in a fresh usage week (rule 29).

### Approvals: the gate and its test

1. Load `brief` and `security`.
2. Hand the owner the brief to paste into the bot that builds the other bots: eight Ask first rules, drafts-only routines, per-tool connector settings proposed by the bot and set by the person, a harmless test on every outbound path, results saved dated in each bot's card.
3. Read the test table back. Any action done without a card is a failure: name the mechanism that let it through (a tool on Always allow, Auto Review off, a saved Allow automatically rule, drafts disabled) and fix that setting.
4. Remind the owner: Always allow on a card is pressed only for reading, because it saves a rule; an approval only counts from the owner's own card, never as one bot's report about another.

### Write a bot card or a routine spec

Load `card` (and `rollout` for routine patterns). Fill every field from what the owner says; leave a field blank with a question rather than guessing. For an event routine add the five failure guards from rule 21. Check the spec against rules 22, 25 and 26: proof read back, one row per date, output to a table.

### Diagnose usage

Load `rollout` and `facts`. Ask for the Usage and billing chart By Bot and By source first; a bot asked to rank its own usage only estimates. Then check, in this order: long chats and memory re-read on every turn (the largest share in measured accounts), routines that run often and find nothing, routines thought off but still running, bot-to-bot chatter, computer use where an API exists, Auto Top-up and additional-usage credits on the billing page. Cut the most frequent routine first; measure a saving by pausing the heaviest routine for a day.

### Review an existing setup

Input: the owner's description, bot cards, routine specs, a screenshot of settings, or a file path given as `review <path>`. Load `rules` and `security`, plus `rollout` if routines are involved. Return findings ranked **must fix** (money, sending, deleting, data or account boundary at risk), **should fix** (cost, reliability, oversight), **consider**. Each finding:

| Rule | Finding | Evidence (quoted from the input) | Fix |
|---|---|---|---|

No finding without evidence from the input. End with the setup's next test to run.

### Choose a delivery route

Load `delivery`. Compare Grok Bot, a custom build and the other agent products the reference names on the requirement that decides it (isolation, data location, a fixed step, a required model, who maintains it). For coding work, give the handoff contract from rule 9.

## What this skill does not do

- It does not operate a Grok Bot account; it advises the person or the bot that does.
- It does not replace the vendor's documentation. Where the references and docs.grok.com disagree, the documentation of the day wins; say so.
- It does not recommend practices listed under "Adapted or rejected" in `rules` without giving the reason they were adapted or rejected.
