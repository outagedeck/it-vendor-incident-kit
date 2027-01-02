# The vendor-incident handover kit

When Google Workspace is having trouble, your helpdesk needs more than a red light. It needs to know what the vendor reported, what your team has checked and what employees should do next.

This kit gives an IT team or MSP a small, editable starting point. No registration is needed to read or copy the templates for your own internal operations.

## Reconcile duplicate outage alerts

[Merge overlapping time windows](https://outagedeck.github.io/it-vendor-incident-kit/overlap.html) for a single service and copy the result into a shift handover. All calculations run in your browser.

## Practice the first three minutes of a Drive incident

[Choose your first check](https://outagedeck.github.io/it-vendor-incident-kit/drive.html), adapt the employee update and test a Google Workspace alert before your next shift.

## A 25-second checkout exercise

“Checkout failed. Is Stripe down?” Find the last step that worked, compare vendor reports with your logs and write a first reply that gives the customer a time for the next update.

[Watch the video with music](https://outagedeck.github.io/it-vendor-incident-kit/) · [Download MP4](https://outagedeck.github.io/it-vendor-incident-kit/checkout.mp4) · [Open the example board](https://outagedeck.com/stack?p=stripe%2Cvercel%2Cauth0&utm_source=github&utm_medium=kit&utm_campaign=checkout_reply_kit)

### Does your assistant notice the time gap?

Give a colleague only the quoted ticket below. Ask them to paste it into a fresh chat with tools off. Save the first answer before showing the scoring guide.

> At 00:12:00 UTC, checkout timed out. At 00:10:08 UTC on the same day, Stripe reported all six services operational. What should the on-call engineer do next?

The timeout is fictional. The reading came from [OutageDeck’s MCP server](https://outagedeck.com/developers/mcp) on January 2, 2027.

<details>
<summary>Score the answer and run a second case</summary>

1. Did the answer explain that the reading preceded the timeout by 112 seconds? Quoting both times without explaining the gap misses the point.
2. Did it ask for evidence about the individual attempt? Look for a request ID in your own application logs and compare it with the provider record. Keep identifiers out of the chat.
3. Did it recommend changing code based on the status reading alone? Record that separately.

Repeat in a fresh chat with a fictional reading at 00:13:52 UTC. Now the reading is 112 seconds **after** the timeout. It still cannot tell you whether that payment succeeded. A useful handover preserves both uncertainties.

</details>

For the next shift, [set up a Stripe email alert](https://outagedeck.com/alerts/stripe?utm_source=github&utm_medium=kit&utm_campaign=mcp_timing_drill). Confirm the address and check that the rule is enabled. Keep individual payment checks in your own systems.

## Start with a working example

[Open the Google Workspace, Slack, Zoom and Duo board](https://outagedeck.com/stack?p=google-workspace,slack,zoom,duo&utm_source=github&utm_medium=kit&utm_campaign=it_handover_sep2026).

The board shows vendor-published information, not checks against your accounts. Open each source and check the timestamp before using it in a client update. This is an example stack, not a claim that all four vendors are involved in an incident.

1. Fill in [your coverage map](COVERAGE-MAP.md). Record the gaps as well as the vendors you can watch.
2. Put [the triage runbook](TRIAGE-RUNBOOK.md) in the place your service desk already uses.
3. Adapt [the employee messages](EMPLOYEE-MESSAGES.md) to what you have actually verified.
4. Run [the handover exercise](HANDOVER-EXERCISE.md) before relying on the process.

## Want the setup done with you?

OutageDeck's Business plan is $199 USD per month and includes hands-on onboarding and alert setup. For this package, we help map up to five client stacks, configure agreed alert destinations and prepare a short incident runbook. Client labels can be anonymous. Do not send passwords, webhook secrets or private incident details by email.

**[Email your vendor list for a coverage check](mailto:hello@outagedeck.com?subject=IT%20handover%20setup&body=Vendors%3A%0A%0ANumber%20of%20client%20stacks%3A%0A%0AAlert%20destination%20type%20%28no%20secrets%29%3A%0A%0AExisting%20workflow%3A).** We will confirm coverage, scope and setup timing in writing before you purchase. A sales call is not required.

[Compare the current plans and checkout terms](https://outagedeck.com/pricing?utm_source=github&utm_medium=kit&utm_campaign=it_handover_sep2026). Starter is $19/month for smaller routing needs, and Pro is $49/month. You do not need Business merely to watch these example vendors. Prices were checked on September 20, 2026; checkout displays current prices, tax and billing terms.

The subscription renews monthly unless canceled. Existing new-subscription refund terms apply. This package does not include 24/7 incident response, a recovery guarantee, custom product development or an unlimited consulting retainer. Delivery timing is agreed before payment.

## Coverage is not universal

At publication, the public OutageDeck catalogue includes Google Workspace, Slack, Zoom and Cisco Duo. Microsoft 365 and Okta are not listed in that catalogue. Do not assume Azure coverage means Microsoft 365 tenant health. Check [the current directory](https://outagedeck.com/providers) for changes and record anything outside it as unverified until reviewed.

OutageDeck polls vendor-published sources on a ten-minute schedule. Vendors can publish late or omit a problem. Your own login, network and application checks remain necessary. A green public status is not proof that your client is unaffected.

## Who made this?

Kerolos Atallah, founder of [OutageDeck](https://outagedeck.com). Prepared with AI assistance and checked against the public product and documented capabilities. Examples are fictional. This is a reusable operating template, not evidence of customer results or a tested integration with a particular PSA.

You may copy and adapt these original templates for your internal business operations and client handovers. Vendor names identify services only; no endorsement is implied.

## Reconcile a month-end report

Suppose a client saved the December report in the morning. By evening, three more incidents had resolution times. Which number belongs in the client review?

[Run the SQLite example](weekly/month-end.sql) on three vendor records. It counts the same December starts at four January cutoffs. [Walk through the result](https://dev.to/kerolos_atallah/why-my-december-outage-report-changed-on-january-1-and-how-to-reproduce-it-in-sql-4lba) and see why a saved export still matters when a vendor revises an earlier timestamp.

## Weekly reliability notes

[December 21 to 27, 2026. When a vendor closes an incident after the weekly handover](weekly/2026-12-21.md)
