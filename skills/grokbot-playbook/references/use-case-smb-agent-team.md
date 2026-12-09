---
title: Grok Bot use case - bot team for a small business
review_by: 2027-06-09
---

<!-- grokbot-playbook reference, generated 2026-12-09 from the maintainer's Grok Bot wiki. Edit the wiki and re-run the sync, not this file. -->
# Grok Bot use case - bot team for a small business

A bot team for a small business is a set of AI agents built for one industry and installed in one company: a chief of staff and one bot per platform or function. The owner texts or calls the chief of staff and receives a short report. The case is documented by Nick Vasilescu, who built such a team as a custom product and describes how it is sold to small businesses.

## The gap it fills

A general bot app does not configure itself for a dental clinic or an insurance agency, and the owner has no time to learn it. A team that arrives already shaped to the industry's work removes the setup ([07:29](https://youtu.be/67BmkptgTms?t=449), [08:35](https://youtu.be/67BmkptgTms?t=515)).

## A typical team

| Bot | Platform or function | Work |
|---|---|---|
| Chief of staff | Chat, phone | Takes requests by text or call, routes tasks, reports |
| Inbox bot | E-mail | Sorts, drafts replies, follows up |
| Front desk bot | Phone, calendar | Bookings, reminders, answers to common questions |
| Outreach bot | LinkedIn or another channel | Finds prospects and timing signals, drafts the messages and the call brief; a person or an outreach tool sends |
| Billing bot | Invoicing tool | Prepares invoices and payment reminders for approval |
| Website bot | The company website | Keeps pages current, publishes updates |
| Community or social bot | The company's community or social account | Drafts posts, answers members |

The table combines the bots named in the source - a bot per platform, a front desk role, a website bot - into one example team. Each bot owns one platform and holds only that platform's logins ([13:58](https://youtu.be/67BmkptgTms?t=838)).

## Identity per bot

In the documented build each bot has its own e-mail address, its own phone number and its own cloud computer. The owner calls the chief of staff, gives three tasks, and watches the bot work on several screens ([10:28](https://youtu.be/67BmkptgTms?t=628)). For a small business the phone number is the feature owners ask for, because they prefer to call or leave a voice note ([12:47](https://youtu.be/67BmkptgTms?t=767)).

| Element | Grok Bot as hosted | Custom build in the documented case |
|---|---|---|
| Computer | One per account, shared by all bots | One per bot |
| E-mail | The owner's connected mailbox | An address per bot |
| Phone | Chat and voice in the app | A number per bot for calls and texts |
| Connections | Plugins | A connector service with many business apps behind one interface |

Separate identity per bot is therefore a reason to choose a custom build. See [Delivery routes](delivery-routes.md).

On Grok Bot as hosted the same team is shaped differently:

- All bots share one browser, so each platform holds one login per account, and the computers browse from shared datacenter addresses that platforms flag. Owners report LinkedIn restrictions after about 30 messages in four and a half hours, and blocks on Instagram, Reddit and Amazon ([r/GrokBot 1wp291u](https://www.reddit.com/r/GrokBot/comments/1wp291u/), 1xiyrx0, 1xa4kex, 1xh27k1). The outreach bot therefore drafts and a person or a scheduler sends (see [Team design](team-design.md)).
- The bots split by inbound stream and are routed by kind through one front door: in one real estate team a finished meeting arrives by webhook, the chief files the transcript and hands transaction items to the transaction bot, and mail is triaged the same way ([Mike Weisman, 03:14](https://youtu.be/yb8Vq-l7Mis?t=194)). A stream gets its own bot only when its volume justifies one.
- Owners start with two bots once one process is mapped by hand; a bot works only as well as the process it is given ([1wl6cd2](https://www.reddit.com/r/GrokBot/comments/1wl6cd2/); 1y7r4mj [VERIFY]).

## Finding what the bots should do

The work is found by watching the client do it. The builder sits with the first client and has them share their screen while they do a manual task, such as creating an invoice or assembling a quote ([44:12](https://youtu.be/67BmkptgTms?t=2652)). Each manual task that repeats is a candidate for a bot's routine.

## What the person keeps doing

- Decisions on money, hiring and customers.
- Approval of anything that goes to a customer until a routine has earned trust.
- The relationships. A business chooses the person it works with as well as the system ([38:49](https://youtu.be/67BmkptgTms?t=2329)).

## Limits

- The source is the co-founder of a company that sells the cloud computers used in the custom build.
- One customer is described as in build. No delivered result and no price paid is shown.
- The custom product was built in one 36-hour session without a code repository or tests. A system that holds a company's e-mail, phone line and logins needs a security review before client use. See [Security and governance](security-and-governance.md).
- A bot that telephones or writes to a company's customers must say that it is an AI and must handle their personal data lawfully.

## Sources

- [The $1M+ Solo Grok Bot Business](https://www.youtube.com/watch?v=67BmkptgTms) - Greg Isenberg with Nick Vasilescu.
- Bops repository: https://github.com/OrgoAI/bops (read 2026-11-22).
- [My Grok Bot Setup: The AI Bot Team Running My Real Estate Business](https://www.youtube.com/watch?v=yb8Vq-l7Mis) - Mike Weisman.
- r/GrokBot threads 1wp291u, 1xiyrx0, 1xa4kex, 1xh27k1, 1wl6cd2, 1y7r4mj (read 2026-12-08 and 09).
