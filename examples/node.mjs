// Lobbying Registrations Scraper - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Health care clients in California
const run = await client.actor('Turboextract/lobbying-registrations').call({
    "issueAreas": [
        "HCR",
        "MMM"
    ],
    "clientStates": [
        "CA"
    ],
    "postedWithinDays": 90,
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.client, item.lobbyingFirm, item.issueAreas);
}
