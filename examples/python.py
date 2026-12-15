"""Lobbying Registrations Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Registrations from the last 7 days
run = client.actor("Turboextract/lobbying-registrations").call(run_input={
    "postedWithinDays": 7,
    "maxResults": 200
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("client"), item.get("lobbyingFirm"), item.get("issueAreas"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
