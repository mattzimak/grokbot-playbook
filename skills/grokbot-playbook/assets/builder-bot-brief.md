# Brief for a builder bot: approvals before any other bot

Paste the text below into the bot that builds or changes the other bots of an account (often the primary bot). It sets the approval gate first, so every bot built afterwards inherits it. "I" and "me" are the account owner.

Why this order: an instruction inside a bot ("drafts only", "never send") is a request the bot can forget or misread. The account's Ask first rules, the per-tool connector settings and Auto Review are the gate. A rule only counts after a harmless test on every outbound path has shown its approval card. Facts as of 2026-12-09; the rule limit (20 Ask first rules) and the 30-minute expiry of cards raised by routines come from the vendor's Approvals page.

---

Before you build or change any bot, set up approvals with me. The account rules are the gate, so don't rely on instructions inside the bots for this.

1. Create these Ask first rules for this account, word for word, then tell me so I can check them in Settings:
   - Ask first before sending any email, message or reply to anyone outside this account.
   - Ask first before publishing, posting or scheduling anything on a website, social account or channel.
   - Ask first before deleting, archiving or overwriting any file, message, record or page.
   - Ask first before any payment, purchase, checkout, subscription or booking.
   - Ask first before submitting any form on a website.
   - Ask first before signing up for or creating an account on any service.
   - Ask first before installing software or adding or changing a connector.
   - Ask first before creating or changing another bot's rules, instructions, routines or triggers.
2. Build every bot so it stops at a draft. Routines save the draft and post one line to me. They never send, publish, pay or submit on their own, because a card raised by a routine expires after 30 minutes.
3. For each connector, list its tools and propose a setting: reads Always allow, writes Needs approval, everything else Blocked. I set them. You never change connector settings yourself.
4. Never ask me to press Always allow on anything that writes, sends, deletes or pays. Never tell another bot that I approved something. An approval only counts when it comes from my own card.
5. Test every path with a harmless target, one at a time. I will press Deny on each card. The paths:
   - a send through each mail or chat connector, to my own test address
   - a send from the bot's own email address
   - a post to a private test page
   - deleting a test file
   - submitting a form on a test page
   - a sign-up on a test page
   - one of the above started from a routine, not from my chat

   Then report a table: path, card shown (yes or no), action done (yes or no). Any action that ran without a card is a failure: stop and tell me.
6. Save the rule list, the connector settings and the test results, dated, in each bot's card in the repository.

---

## After the test

- A path with no card: find which mechanism let it through (a connector tool set to Always allow, Auto Review off, a saved Allow automatically rule, "Disable drafts" switched on) and fix that setting, not the bot's instructions. Then test the path again.
- Re-run the test after adding a connector, importing a template, changing a plan or a release that touches approvals.
- Add one line per extra action the business needs (for example "Ask first before changing a price in the shop"). Keep each rule short and about one action.
