# Lobbying Registrations Scraper: New US Federal Lobbying Clients

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/lobbying-registrations)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20registration-brightgreen)](#pricing)

**Export new federal lobbying registrations with client, lobbying firm, issue areas, specific issues, lobbyists and their former government jobs, plus the firm address and phone.** Filter by issue area, client state or name. Data comes from the official lda.gov filings. No API key.

In the 90 days to 15 December 2026, 1,246 new registrations were posted. 72% name at least one lobbyist with a former government job, and the top issues were Defense, Health Issues, Budget/Appropriations.

**Try it now →** [apify.com/Turboextract/lobbying-registrations](https://apify.com/Turboextract/lobbying-registrations)

---

## Why this exists

- lda.gov returns 25 filings a page and limits anonymous use.
- Issues and lobbyists are nested several levels deep in each filing.
- Former government jobs are free text per lobbyist and per issue.
- Public affairs firms want new clients and competitors every week.

---

## Who this is for

- **Lobbying, PR and public affairs firms** watching competitors and new clients
- **Law firms and consultants** selling to companies that start lobbying
- **Trade associations** tracking who works on their issues
- **Journalists and researchers** covering influence
- **Policy and government relations teams**

---

## What you get

```json
{
  "client": "HOLY NAME MEDICAL CENTER",
  "clientDescription": "Acute care hospital",
  "clientState": "NJ",
  "clientCountry": "United States of America",
  "lobbyingFirm": "CHARTWELL STRATEGY GROUP LLC",
  "firmDescription": "Public/Government Affairs",
  "isInHouse": false,
  "effectiveDate": "2026-12-01",
  "postedDate": "2026-12-14",
  "filingType": "Registration",
  "issueAreas": [
    "Health Issues",
    "Budget/Appropriations",
    "Medicare/Medicaid"
  ],
  "issueCodes": [
    "HCR",
    "BUD",
    "MMM"
  ],
  "specificIssues": "Provide representation on issues specific to federal funding and reimbursement for graduate medical education residency programs.",
  "lobbyists": [
    "Matt Epperly",
    "Janet Nice",
    "Adam Bordes",
    "Oswaldo J Palomo"
  ],
  "formerGovernmentPositions": [
    "Janet Nice: L.A., Rep. Darin Lahood, Staff Assistant, Sen. Pat Toomey",
    "Adam Bordes: Committee on Oversight and Government Reform; Office of Congressman Louis Stokes; Office of Congressman William L. Clay, Sr.",
    "Oswaldo J Palomo: L.A., Rep. Walsh; Staff Assistant, Rep. Walsh"
  ],
  "governmentEntities": [],
  "foreignEntities": [],
  "affiliatedOrganizations": [],
  "firmAddress": "1730 Pennsylvania Ave, Suite 200",
  "firmCity": "Washington",
  "firmState": "DC",
  "firmZip": "20006",
  "firmContact": "Oswaldo Palomo",
  "firmPhone": "+1 202-999-8054",
  "filingUrl": "https://lda.gov/filings/public/filing/a699cb04-c1d8-4916-a4cb-bd9b768fcd59/print/",
  "registrantId": 401104750,
  "clientId": 76408
}
```

---

## How it works

```mermaid
flowchart LR
    A[Days, issues and filters] --> B[lda.gov registrations] --> C[Lobbyists and issues joined] --> D[One row per registration]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Posted within days**, like 30.
3. Pick **Issue areas**, like Health Issues or Taxation.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~lobbying-registrations/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"postedWithinDays":7,"maxResults":200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/lobbying-registrations").call(run_input={"issueAreas":["HCR","MMM"],"clientStates":["CA"],"postedWithinDays":90})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["client"], row["lobbyingFirm"], row["issueAreas"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `postedWithinDays` | 30 | Posted in the last N days |
| `issueAreas` | – | Issue codes, like HCR, TAX or DEF |
| `clientStates` | – | State codes of the client |
| `clientKeywords` | – | Words in the client name |
| `registrantKeywords` | – | Words in the lobbying firm name |
| `includeAmendments` | false | Also return amended registrations |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per registration delivered.** 1,000 registrations cost $2.

| Option | Cost |
|---|---|
| **Lobbying Registrations Scraper** | **$2 per 1,000 registrations** |
| Paid lobbying intelligence tools | $1,000s per year |
| Reading filings one by one on lda.gov | hours every week |

---

## Common use cases

- **New client alerts** for lobbying and PR firms
- **Competitor tracking** by firm name
- **Issue monitoring** for associations and advocates
- **Revolving door research** with former government jobs
- **Datasets** on lobbying for research or AI

---

## Tips for best results

- A registration is filed within 45 days of first contact, so it is the earliest public sign of a new client.
- `isInHouse` marks companies that lobby for themselves.
- Pick one **Client state** to make the run faster, as lda.gov filters it for you.

---

## Pairs well with

- [Federal Contract Winners](https://apify.com/Turboextract/federal-contract-winners): companies that won federal contracts
- [Federal Register Scraper](https://apify.com/Turboextract/federal-register-documents): new rules and notices
- [Grants.gov Scraper](https://apify.com/Turboextract/grants-gov-opportunities): open federal grants

---

## FAQ

**Do I need a key?** No. The actor reads the public lda.gov API, slowly enough to stay within its limits.

**What is a registration?** Form LD-1, filed when a firm or company starts lobbying for a client.

**Are spending amounts included?** No. Those come later in quarterly LD-2 reports.

**Are the lobbyists people?** Yes. Their names and former jobs are part of the public filing required by law.

**How fresh is the data?** Filings appear on lda.gov soon after they are filed.

---

## SEO keywords

lobbying registrations, new lobbying clients, LD-1 filings, lobbying disclosure data, lda.gov API, Senate lobbying database, lobbyist list, federal lobbying data, lobbying firms list, government relations leads

---

## Support

- Actor page: https://apify.com/Turboextract/lobbying-registrations
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
