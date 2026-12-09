# Grok Bot Playbook

[![License](https://img.shields.io/github/license/mattzimak/grokbot-playbook)](https://github.com/mattzimak/grokbot-playbook/blob/main/LICENSE) ![Version 0.1.0](https://img.shields.io/badge/version-0.1.0-black) ![32 rules](https://img.shields.io/badge/32%20rules-2ea043) ![13 references](https://img.shields.io/badge/13%20references-2ea043) ![Unofficial](https://img.shields.io/badge/Unofficial-lightgrey)

A Claude Code skill for setting up and running a team of Grok Bot bots in a business. It covers what to decide before the first bot, how many bots to run and what each one owns, how approvals actually stop a send or a payment, how to keep routines cheap and reliable, and when Grok Bot is the wrong tool. Ask Claude a Grok Bot question and it answers by numbered rule, with the evidence behind it: a vendor documentation page, a video timestamp or an owner's report.

Grok Bot is xAI's app for AI coworkers. An account holds a few bots, each with one job and its own memory. The bots share one always-on cloud computer, message each other and run routines on a schedule. The product is new and changes every few days, so most of what goes wrong comes from settings nobody checked: approval cards that expire before anyone sees them, a usage week gone in two days, a bot posting from the owner's account. The playbook collects the setups that held up and the ones that cost more than they returned.

## What it does

- **Answers setup questions by rule.** "Which bots do I need", "how do approvals work", "why did my usage run out", "should this be a routine or a skill". Claude names the rule (for example rule 14 or rule 21), gives the call, and cites where it comes from.
- **Designs a team.** From the outcomes you want to a roster of three to five bots, one card per bot, and the order to introduce them in.
- **Writes the approval gate.** A paste-ready brief for the bot that builds your other bots: eight Ask first rules, drafts-only routines, per-tool connector settings, and a harmless test of every outbound path with a results table.
- **Reviews a setup.** `review <path>` on your bot cards, routine specs or a description returns findings ranked must fix, should fix, consider, each with the rule, the evidence quoted from your input and the fix.
- **Diagnoses usage.** Starts from the measured usage chart, then works through long chats, empty routines, bot-to-bot chatter and clicking where an API exists.
- **Says when not to use Grok Bot.** Data that must stay in the EU, bots that must be isolated from each other, steps that must run identically every time, a required model.

## Install

**As a plugin, Claude Code in a terminal:**

```
/plugin marketplace add mattzimak/grokbot-playbook
/plugin install grokbot-playbook@mattzimak-grokbot
```

**VS Code extension:** type `/plugins` on its own to open **Manage plugins**. On the **Marketplaces** tab, add `mattzimak/grokbot-playbook`. On the **Plugins** tab, find `grokbot-playbook`, click **Install** and pick a scope. The two `/plugin` lines above do not work in the VS Code panel.

**From a shell**, without starting a session:

```
claude plugin marketplace add mattzimak/grokbot-playbook
claude plugin install grokbot-playbook@mattzimak-grokbot
```

**As a plain skill** (any agent that reads Agent Skills):

```
npx skills add mattzimak/grokbot-playbook
```

or copy [skills/grokbot-playbook](skills/grokbot-playbook) into `~/.claude/skills/`.

Then ask, or call it by name:

```
/grokbot-playbook:grokbot-playbook which bots should a three-person agency start with?
/grokbot-playbook:grokbot-playbook brief
/grokbot-playbook:grokbot-playbook review notes/bot-cards.md
```

Installed as a plain skill, the command is `/grokbot-playbook`.

## The rules

32 rules in six groups. The skill holds each one as a line; [best-practices.md](skills/grokbot-playbook/references/best-practices.md) holds the full text with its sources, and the practices that were adapted or rejected with the reason.

| Group | Rules | In short |
|---|---|---|
| Accounts | 1-5 | One account per business or client, never merged, Privacy Mode on, one tier above need with Auto Top-up off |
| Roster | 6-9 | The primary bot is the front door, three to five bots each owning an outcome, a card per bot, coding handed to a coding agent under a contract |
| Instructions and memory | 10-13 | Under ten hard rules per bot, one repository per account as the master copy, fresh starts for bloated bots, handoffs that end the exchange |
| Approvals and credentials | 14-20 | Ask first rules tested on every path, per-tool connector settings, drafts on, narrow credentials, the bots' own mailbox and identity |
| Routines and cost | 21-29 | Events before polling, failure-only reports with proof, critical steps outside the bot, interfaces before clicking, routine specs, a monthly audit, a daily usage budget |
| Computer, browser and templates | 30-32 | The bot's computer is disposable, no important account in its browser, templates read before import |

The principle under most of them: instructions are requests, settings are gates. "Drafts only" in a bot's instructions is a sentence it can forget. An Ask first rule, a blocked tool, a narrow credential or a separate account is what stops the action, and only after a test has shown the card.

## What is inside

```
skills/grokbot-playbook/
  SKILL.md                 router: how to work, the 32 rules, seven workflows
  scripts/ref.sh           prints a reference by short name (ref.sh list), one rule (ref.sh rule 14)
                           or matching lines across all of them (ref.sh find expire)
  assets/
    builder-bot-brief.md   the approval brief to paste into your builder bot
    bot-card.md            bot card, job spec and routine spec template
  references/
    overview.md            what Grok Bot is, when it fits and when it does not
    best-practices.md      the 32 rules in full, and what was adapted or rejected
    product-facts.md       accounts, computer, memory, routines, approvals, Vault, connectors, plans
    team-design.md         the front door, roster, bot vs skill vs routine, the job spec
    setup-blueprints.md    owner account, client account, write access, first-day checklist
    security-and-governance.md
    rollout-and-operations.md
    delivery-routes.md     Grok Bot vs a custom build vs other agent products
    use-case-*.md          content team, growth system, newsletter and directory, small business
    sources.md             every page, video and thread behind the references
```

## Where it comes from

The references are generated from a working wiki kept while setting up and running Grok Bot accounts. The facts were checked on 9 December 2026 against the vendor documentation at docs.grok.com (36 pages) and the release log up to 1.9.0, practitioner videos (each cited with a timestamp) and owners' reports on r/GrokBot, X and the Cursor forum. A claim that rests on one report is marked `[VERIFY]`. Vendor statements and creators who sell a course or a service are labelled as such in [sources.md](skills/grokbot-playbook/references/sources.md).

The product releases every few days. The skill tells Claude to date every product fact and to check docs.grok.com when an answer depends on a setting, a limit or a price. If you find something out of date, open an issue with the page or release that changed it.

## About

Built by [Matt Zimak](https://mattzimak.com), who runs an automation agency and sets up agent teams for small businesses.

Unofficial: not affiliated with, sponsored by or endorsed by xAI. Grok and Grok Bot are trademarks of their owner, used here only to describe what the playbook refers to. The text is licensed under [CC BY 4.0](LICENSE); the script under [MIT](LICENSE-CODE).
