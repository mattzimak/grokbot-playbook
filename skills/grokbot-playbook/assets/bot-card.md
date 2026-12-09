# Bot card: <bot name>

One card per bot, kept in the account's repository (rule 11), not only in the bot's memory. The first block is the role (rule 8); the job spec is for a bot that runs unattended; the last block records the approval setup and its test (rule 14).

Updated: <YYYY-MM-DD> by <person>

## Role

| Field | Content |
|---|---|
| Job | One sentence: the outcome this bot owns |
| Must not | What it never does (each item also an Ask first rule or a blocked tool if it matters) |
| Belongs to other bots | Shared destinations it does not write to (calendar, CRM, sheet): it sends that bot a request |
| Stops and asks when | Each case with one example: a missing fact or login; a person outside an agreed category; a source still unreachable after two tries |
| Wakes | Chat only / routine (schedule) / event trigger (new mail, message, webhook, changed page) |
| Reports to | Where its one-line report goes, and where failures go |
| Voice | One line |

## Job spec (bots that run unattended)

| Part | Content |
|---|---|
| Data source | Where the input comes from, in order of preference |
| Schedule | When it runs; an event trigger before a timer (rule 21) |
| Filter | What it leaves out |
| Output | What a good result looks like, and the exact destination with its fields |
| Approval | What a person approves before anything leaves |
| Metric | The outcome number that shows it worked (not activity) |
| Write-back | Where the result is recorded, so the next run compares against it |

## Routine spec (one block per routine)

- **Goal:** the outcome it serves.
- **Sources:** in order; what to do when one fails (stop after the same error twice).
- **Destination:** document or table by identifier; one row per date, overwritten on a re-run; a blank field rather than a guess.
- **Must not drift:** the rules that hold on every run.
- **Proof:** read the result back and report a link, row or message ID; write the row before sending.
- **Event routines:** handled-ID check, narrow trigger filter, self-trigger line ("ignore anything sent by you or another bot unless named here"), read the whole thread, daily heartbeat.
- **Report:** one line on success; a failure says how urgent it is.

## Hard rules (under ten lines, saved in this bot's own chat as standing rules)

1.
2.
3.

## Approvals and access

| Item | Setting |
|---|---|
| Ask first rules on the account | List, or link to the account's rule list |
| Connectors and per-tool settings | Connector: reads Always allow, writes Needs approval, rest Blocked |
| Logins on the bot's computer | Each login, its scope, who owns it |
| Drafts | On |

## Approval test (dated)

| Date | Path | Card shown | Action done |
|---|---|---|---|
| | Send through <connector> to a test address | | |
| | Send from the bot's own address | | |
| | Post to a private test page | | |
| | Delete a test file | | |
| | Submit a test form | | |
| | Sign-up on a test page | | |
| | One path started from a routine | | |

Any action done without a card is a failure: fix the setting, then test again.

## Measures (to unlock the next bot)

Drafts used / edited / discarded, factual errors, usage per run. Reviewed monthly with the usage chart (rule 28).
