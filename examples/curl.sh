#!/usr/bin/env bash
# Lobbying Registrations Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~lobbying-registrations"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Registrations from the last 7 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "postedWithinDays": 7,
    "maxResults": 200
  }'

# 2. Health care clients in California (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issueAreas": [
      "HCR",
      "MMM"
    ],
    "clientStates": [
      "CA"
    ],
    "postedWithinDays": 90,
    "maxResults": 200
  }'

# 3. Defense and aerospace lobbying (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issueAreas": [
      "DEF",
      "AER"
    ],
    "postedWithinDays": 60,
    "maxResults": 200
  }'
