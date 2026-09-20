# Coverage map

Copy this into your internal documentation. Use anonymous client labels in anything shared outside your organization. Never include credentials, webhook URLs or personal employee data.

| Client label | Workflow | Vendor and component | Official source | Verified coverage and region | Local check | Primary / backup owner | Alert destination name | Last reviewed |
|---|---|---|---|---|---|---|---|---|
| Example A, fictional | Send and receive email | Google Workspace / Gmail | https://www.google.com/appsstatus/dashboard/ | Confirm the relevant service on the live source | Send a permitted test message and verify receipt | Fill in | Team incident channel | Fill in |
| Your client | Fill in | Fill in | Fill in | Mark unknowns explicitly | Fill in | Fill in | Name only, no secret | Fill in |

## Public-catalogue check at publication

Checked September 20, 2026 against https://outagedeck.com/api/v1/providers . Inclusion confirms a catalogue entry, not complete component or tenant coverage.

| Vendor | Entry | What still needs checking |
|---|---|---|
| Google Workspace | google-workspace | Required application, vendor acknowledgement and local workflow |
| Slack | slack | Affected functions and your workspace |
| Zoom | zoom | Meeting/phone scope and your account |
| Cisco Duo | duo | Relevant deployment and authentication flow |
| Microsoft 365 | Not listed | Review authorized tenant service-health source separately |
| Okta | Not listed | Verify an appropriate source and support before purchase |

Before handing over: every important workflow needs an owner and an evidence source. An empty cell is a task, not implied coverage.
