# Vendor incident triage

## First report

Record the symptom, time, affected workflow and known scope. Keep employee details in your normal internal system. Do not send them to a public status service.

## Check both sources of evidence

- Open the official vendor report and note its link, update time, component and region.
- Check the affected workflow through your normal authorized test procedure.
- Record whether the vendor report explains the symptom, might be related or does not match.
- If a feed is stale or unavailable, label the evidence unavailable. Do not label the vendor down merely because a fetch failed.

## When a delivery receipt is late

A dispatcher sees “pending” beside a message. Before anyone resends it, ask which step is missing. Did the provider accept the message? Did the phone receive it? Did the receipt reach the application?

In [Twilio's December 31 incident](https://status.twilio.com/incidents/lvw3hcv9t918), the vendor described delayed MMS delivery receipts for T-Mobile subscribers in the United States. A missing receipt alone cannot tell you whether the person got the message. A second send could give them two copies.

Use an approved test phone on the affected network. Record these times in UTC and leave any missing observation marked unknown.

| Provider accepted the test | Test phone displayed it | Application received the receipt |
|---|---|---|
| Unknown | Unknown | Unknown |

If the phone displays the message first, tell the next shift exactly what you observed. Keep the scope to that test phone and route.

### Set up the next alert

Open the [incident record](https://outagedeck.com/incidents/twilio-mms-delivery-delays-from-twilio-to-t-mobile-united-states-2026-12-31?utm_source=github&utm_medium=kit&utm_campaign=incident_handoff_dec2026). The email form covers Twilio as a whole, including incidents outside this carrier route. Check whether the team already has that alert. If you need one, enter an inbox you manage, choose **Get alerts** and confirm from the inbox.

In your account, check that the Twilio rule is enabled and use **Send test**. Have a second technician find the test in the agreed inbox. Record the time separately from the MMS test above. The two messages check different routes.

## Communicate

Assign one incident owner and a time for the next update. Separate vendor statements from your own findings. Use EMPLOYEE-MESSAGES.md as a starting point, replacing every field and removing unsupported claims.

## Workarounds

Have the responsible team test a workaround before recommending it. Record its limits. Do not disable authentication or other protections to bypass a service problem.

## Recovery

A vendor-resolved notice prompts a check. It does not automatically close the client incident. Verify the affected workflow, review remaining reports, record the result and send the appropriate update.

## Small review

Record which alerts were relevant, whether ownership was clear, and where the coverage map was wrong. Change that map before the next incident. Do not claim time saved unless it was measured.
