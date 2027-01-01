# A handover exercise that does not cause an outage

Choose a historical vendor incident. Mark every exercise message TEST. Do not send to production employee or client groups without the channel owner's agreement.

| Check | Pass evidence | Result |
|---|---|---|
| Coverage | Team can find the official source and relevant component | Fill in |
| Ownership | Primary and fallback know who acts first | Fill in |
| Local verification | Team can describe an authorized workflow check | Fill in |
| Communication | Draft separates observed symptoms from vendor claims | Fill in |
| Notification | If testing alerts, the agreed test reaches the approved destination | Fill in |
| Recovery | Owner checks the workflow rather than closing on vendor status alone | Fill in |
| Handover | Notes and source links are available to the next technician | Fill in |

Record gaps and an owner for each. A written exercise is not an end-to-end alert-delivery test; record those outcomes separately. Do not mark notification delivery passed without observing receipt.

## Replay a shift change during an Elastic Cloud login incident

Give the first technician the 04:46 update below. Hand the ticket to a second technician at 05:15 UTC. Ask them what they can tell a client before reading the final update.

On January 1, 2027, [Elastic reported a console login problem](https://status.elastic.co/incidents/4p7mf3mr17j6). All times are UTC.

| Time | What Elastic reported | What the technician can check |
|---|---|---|
| 04:46 | Users could not log in to the console. | Find the last successful sign-in. Keep any reports about search queries in a separate field. |
| 05:11 | A fix was in place and Elastic was monitoring it. | Ask an authorized tester to try a fresh sign-in. An existing session skips the step that failed. |
| 07:10 | Elastic closed the incident and listed login, sign-up and password reset as affected. | Compare the vendor update with the last local test. If the test still fails, keep the client ticket open. |

A handover at 05:15 could read like this.

> TEST. Elastic reports that console login is working again. We still need a fresh sign-in check. The incoming technician will record the result and time here. We have no evidence yet about this client's search traffic.

**Try the notification route.** [Open an Elastic alert](https://outagedeck.com/account?stack=elastic&utm_source=github&utm_medium=kit&utm_campaign=it_handover_sep2026). Confirm Elastic is selected after sign-in. The [vendor record](https://status.elastic.co/api/v2/incidents/4p7mf3mr17j6.json) lists no affected components, so start with the whole provider. Choose email, save and use **Send test**. Ask the incoming technician for the receipt time. That checks delivery today. It cannot tell you whether a narrower filter would have caught the January incident.
