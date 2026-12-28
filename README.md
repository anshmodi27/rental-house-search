# Rental House Search — near Silver Oak University, Ahmedabad

Minimal techy board of family rental homes: ₹15,000–₹20,000/month, 1–3 BHK,
Gota, Sola (Bhagwat side), Chharodi, Vaishno Devi, Jagatpur, Chandlodiya and
nearby areas within ~5 km of Silver Oak University. No Ghatlodiya.
Listings posted/updated within the last 30 days; fresh (<48h) highlighted.
Direct owner preferred; broker/family status labelled on every row.

Live: https://rental-house-search.vercel.app

## Files
- `index.html` — minimal dark board (BHK pills, search, area/sort, owner/family
  toggles, compact expandable rows: costs, contact, source, map)
- `data.json` — listing data (fresh_listings, excluded_examples, source_notes)
- `vercel.json` — Vercel static hosting config

## Deploy on Vercel via GitHub
1. Push these files to the GitHub repo.
2. On vercel.com → Add New Project → import the repo.
3. Framework preset: **Other** (static). No build command, output = root.
4. Deploy. Every push to the production branch redeploys automatically.

## Updates
Refreshed hourly by Muse research. After every refinement, the live Vercel
site and the GitHub repo are updated too — replace `data.json` (and
`index.html` when the design changes) and push/deploy.
