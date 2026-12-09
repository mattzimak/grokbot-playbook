---
title: Grok Bot use case - newsletter and directory
review_by: 2027-06-09
---

<!-- grokbot-playbook reference, generated 2026-12-09 from the maintainer's Grok Bot wiki. Edit the wiki and re-run the sync, not this file. -->
# Grok Bot use case - newsletter and directory

A niche newsletter and a directory are two small media businesses that a bot team can run with one person. They share their research and send readers to each other. The newsletter case is documented by Billy Howell, who publishes a weekly local newsletter with a bot team; the directory is his described plan.

## Newsletter

| Step | Who | What |
|---|---|---|
| Sources | Person | A list of the best sources for the niche, kept in a sheet or a notes database |
| Research | Research bot, twice a week | Visits the sources and fills a card per item: type, summary, when to publish |
| Selection | Person | Moves the chosen cards to the next column |
| Writing | Automation | Writes each entry in a fixed format |
| Edit and send | Person, with an editorial bot | Final edit, then the newsletter platform sends |
| Social | Social bot | Graphics and the content calendar, as drafts |
| Sales | Sales bot and inbox bot | Prices the ad slots, keeps a sales sheet, watches the inbox for sponsor requests |

- The research bot filters and the automation writes. Writing a fixed two-sentence entry does not need the bot, and moving it out saves usage ([24:36](https://youtu.be/qQluNEfSVHk?t=1476)).
- An inbox routine found a sponsor request that the owner had missed ([25:39](https://youtu.be/qQluNEfSVHk?t=1539)).
- Outbound stays small. A Monday routine adds five prospects, picks the best three, prepares a package for each and drafts the e-mail; the owner edits and sends ([28:39](https://youtu.be/qQluNEfSVHk?t=1719)).
- The sales bot starts by listing everything the newsletter sells. It reads the existing ad slots and their prices, updates the prices from the market and the newsletter's growth, and writes a sales sheet for sponsors ([26:17](https://youtu.be/qQluNEfSVHk?t=1577)).
- A sponsor e-mail passes two readers before it leaves. The sales bot sends its draft to the chief of staff, the chief of staff shows it to the owner, and the owner edits and sends it from the mailbox ([27:27](https://youtu.be/qQluNEfSVHk?t=1647)).
- A separate address for sponsorship requests gives the inbox bot one mailbox to watch. It is a suggestion made in the conversation; no running setup is shown ([Greg Isenberg, 26:50](https://youtu.be/qQluNEfSVHk?t=1610)).
- A landing page written for one prospect supports a sponsor pitch. The site stack below produces it ([38:22](https://youtu.be/qQluNEfSVHk?t=2302)).

## Directory

| Step | Who | What |
|---|---|---|
| Research | Research bot, daily | Investigates one brand or entry and writes a page in markdown |
| Publishing | Engineer bot | Publishes the page to a static site |
| Monetisation | Outbound bot, once there is traffic | Collects referral links and approaches brands for deals |

A directory is curated data on a website. Curated data gains value when assistants answer questions and need sources to cite ([Greg Isenberg, 40:09](https://youtu.be/qQluNEfSVHk?t=2409)).

Design variants of a page are built as branches of the site's repository. Each branch has its own preview link, the owner compares the variants on a phone, and the chosen branch is connected to the domain ([37:30](https://youtu.be/qQluNEfSVHk?t=2250)). The practitioner reports two to three hours for setting up this stack ([37:49](https://youtu.be/qQluNEfSVHk?t=2269)). The site bot holds the login of the domain registrar and can buy a domain with it ([36:50](https://youtu.be/qQluNEfSVHk?t=2210)). See [Security and governance](security-and-governance.md) for logins that spend money.

## How the two feed each other

The newsletter links its readers to the directory. The directory carries referral links. Leads from those links become sponsors of the newsletter ([41:19](https://youtu.be/qQluNEfSVHk?t=2479)). The source names this pair as the lowest barrier to a business run with a bot team ([41:39](https://youtu.be/qQluNEfSVHk?t=2499)).

## Stacks named in the source

| Business | Tools |
|---|---|
| Newsletter | A newsletter platform, a notes database with a board, e-mail |
| Directory and landing pages | A static site framework, a host with preview links per branch, a domain registrar, a code repository |
| Online shop (an experiment) | A shop platform's command-line tool, an import records site for sourcing research, e-mail |

## What the person keeps doing

- Choosing the niche and the sources.
- Selecting what goes into an issue and making the final edit.
- Editing and sending every outbound e-mail.
- Deciding prices and accepting sponsors.

## Limits

- No revenue, cost or time figures are given for any of the three businesses. A second, self-reported case gives time and plan: five bots on the $30 plan run a weekly hyperlocal newsletter and its sponsor outreach in about 20 minutes of the owner's time a week ([r/GrokBot 1wauysb](https://www.reddit.com/r/GrokBot/comments/1wauysb/), 2026-09-08, before 1.0). Another newsletter owner's 19 approved sponsor pitches brought 2 replies in five days ([1x88kzx](https://www.reddit.com/r/GrokBot/comments/1x88kzx/)).
- The directory and the shop are plans and experiments; neither has a reported result.
- A local newsletter is harder to start than a topical one, by the source's own account.
- On screen the bots report "Drafts only. Nothing posted or scheduled." The team prepares; the person publishes.

## Sources

- [Making $$$ with Grok Bot](https://www.youtube.com/watch?v=qQluNEfSVHk) - Greg Isenberg with Billy Howell.
- r/GrokBot threads 1wauysb and 1x88kzx (read 2026-12-08 and 09).
