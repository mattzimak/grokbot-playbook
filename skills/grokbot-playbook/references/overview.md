---
title: Grok Bot
review_by: 2027-06-09
---

<!-- grokbot-playbook reference, generated 2026-12-09 from the maintainer's Grok Bot wiki. Edit the wiki and re-run the sync, not this file. -->
# Grok Bot

Grok Bot is xAI's app for running a team of AI coworkers. An account holds a small number of bots, each with one job and its own memory. The bots share one always-on cloud computer, message each other, work in group chats and run routines on a schedule. The person talks to them in a chat app on desktop or phone.

The wiki describes how a bot team is designed, rolled out and operated for a business, which use cases are documented by practitioners, and where the product's limits are.

## When it fits

- The work is a recurring job with judgement in it: research, drafting, monitoring, follow-up. Routines carry the schedule, bots carry the role.
- The owner wants to direct the work from a phone and receive a short report.
- One project or one business function can be given its own account. The product works best with one mission per account.
- The owner can keep anything critical in an automation tool and use the bots for the steps that need judgement. Routines on the bots are best effort.
- The business accepts drafts for approval. Every documented setup keeps a person on sending, publishing and paying.

## When it does not fit

- The data may not leave the European Union. The cloud computer is hosted in the United States.
- Bots must be isolated from each other. All bots in an account reach the same files, logins, Vault and connected apps.
- The bots must work inside important accounts from their own browser. The computers leave through shared datacenter addresses that some services flag, and each account holds one login per platform.
- The step must run the same way every time. A fixed step belongs in a script or an automation tool, called by the bot or run beside it.
- A specific model is required. The product chooses the model.

## Pages

- [Best practices](best-practices.md) - the wiki's numbered recommendations (fresh starts, usage budget, the disposable computer, templates), and the practices it adapted or rejected
- [Setup blueprints](setup-blueprints.md) - an owner's own account and a client business account, with a first-day checklist
- [Product facts](product-facts.md) - accounts, computer, bots and memory, initiative, routines and triggers, approvals, Vault, connectors, plans, releases, known limits
- [Team design](team-design.md) - the primary bot as front door, bot or skill, group chats, memory and long chats, one bot per platform, the job spec
- [Rollout and operations](rollout-and-operations.md) - one project per account, the four weeks, reporting, event triggers, usage in practice, billing hygiene, a broken computer, routines as best effort, team rollout for companies
- [Use case: content team](use-case-content-team.md) - research to publishing in five stages
- [Use case: growth system](use-case-growth-system.md) - one growth repo and six marketing systems
- [Use case: newsletter and directory](use-case-newsletter-and-directory.md) - a small media business run by a bot team
- [Use case: bot team for a small business](use-case-smb-agent-team.md) - an installed team with one bot per platform
- [Security and governance](security-and-governance.md) - shared computer, check-ins, approvals, payments, credentials, reported incidents, hosting, disclosure
- [Delivery routes](delivery-routes.md) - Grok Bot hosted, a custom build, Hermes self-hosted, Claude with n8n, the coding handoff, templates, inbound webhooks
- [Sources](sources.md) - vendor documentation, videos, user communities, notes
- Changelog

These pages are generated from a working wiki and are refreshed as it changes. Suggest a correction by opening an issue.
