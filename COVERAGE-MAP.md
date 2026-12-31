# Coverage map

Copy this into your internal documentation. Use anonymous client labels in anything shared outside your organization. Never include credentials, webhook URLs or personal employee data.

| Client label | Workflow | Vendor and component | Official source | Verified coverage and region | Local check | Primary / backup owner | Alert destination name | Last reviewed |
|---|---|---|---|---|---|---|---|---|
| Example A, fictional | Send and receive email | Google Workspace / Gmail | https://www.google.com/appsstatus/dashboard/ | Confirm the relevant service on the live source | Send a permitted test message and verify receipt | Fill in | Team incident channel | Fill in |
| Your client | Fill in | Fill in | Fill in | Mark unknowns explicitly | Fill in | Fill in | Name only, no secret | Fill in |

## Test one alert before handing over a client

Choose a workflow you support. Keep a separate row for each client, even when several use the same vendor.

| Workflow | Start with one alert | Check locally |
|---|---|---|
| Staff cannot sign in to Jira | [Jira authentication](https://outagedeck.com/account?stack=jira&services=jira-authentication&utm_source=github&utm_medium=kit&utm_campaign=it_handover_sep2026) | Compare a fresh sign-in with an existing session. Check whether the identity provider reports an issue too. |
| A contract stalls in Docusign CLM | [Docusign CLM](https://outagedeck.com/account?stack=docusign&services=docusign-clm&utm_source=github&utm_medium=kit&utm_campaign=it_handover_sep2026) | Check the last completed workflow step. Confirm that the problem involves CLM before using this alert for a signing ticket. |

Sign in, check the selected service, choose email and save. Click **Send test**. Ask the next person on shift to find the test in the agreed inbox. Record the time in UTC and who will check the next vendor notice. A delivered test confirms the route. Your local check tells you whether a client is affected.

If the inbox creates tickets automatically, agree on a test window with the dispatcher first. Check that one test produces one ticket and that a backup technician can see it.

## Public catalogue check

Checked December 31, 2026 against the [public provider list](https://outagedeck.com/api/v1/providers). Verify component and tenant coverage separately.

| Vendor | Entry | What still needs checking |
|---|---|---|
| Google Workspace | google-workspace | Required application, vendor acknowledgement and local workflow |
| Slack | slack | Affected functions and your workspace |
| Zoom | zoom | Meeting/phone scope and your account |
| Cisco Duo | duo | Relevant deployment and authentication flow |
| Jira | jira | Authentication, application access and identity provider |
| Docusign | docusign | CLM workflow or eSignature, and the affected region |
| Microsoft 365 | Not listed | Review authorized tenant service-health source separately |
| Okta | Not listed | Verify an appropriate source and support before purchase |

Before handing over: every important workflow needs an owner and an evidence source. An empty cell is a task, not implied coverage.
