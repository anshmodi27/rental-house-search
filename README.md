# Rent home find

Minimal techy card board of family rental homes in Ahmedabad: ₹15,000–₹20,000/month,
1–3 BHK, Gota, Sola (Bhagwat side), Chharodi, Vaishno Devi, Jagatpur, Chandlodiya
and nearby areas within ~5 km. No Ghatlodiya.
Listings posted/updated within the last 30 days; fresh (<48h) highlighted.
Direct owner preferred; broker/family status labelled on every card.
Distance is shown in km only.

Live: https://rental-house-search.vercel.app
Repo: https://github.com/anshmodi27/rental-house-search

## Files
- `index.html` — compact card board, dark/light toggle, List / Grid-1 /
  Grid-2 view toggle (persisted), BHK chips, search, area/sort
  (budget/newest/nearest), owner/family toggle chips, ★ save homes
  (localStorage + Supabase cloud sync via email magic-link sign-in, plus a shared household list with invite code, who-added, ❤️/👎 votes and status) with a Saved view and shareable
  `?saved=<ids>` links, tap a card for costs
  (deposit/brokerage/maintenance/pay-at-start) and Call/Source/Map/Share
  actions, near-misses collapsed at the bottom
- `data.json` — listing data (fresh_listings, excluded_examples, source_notes)
- `vercel.json` — Vercel static hosting config
- `sw.js` — service worker for Web Push notifications (no offline caching)
- `push-setup.sql` — Supabase `push_subscriptions` table + RLS. Signed-in
  users manage only their own rows; an anon `select` policy lets the hourly
  send script (no user session/service key) read endpoints. Listing
  endpoints + subscription keys alone cannot send a push — sending requires
  the VAPID private key, which is never committed to this repo. Enable from
  Account → Notifications (installed PWA on iPhone); the hourly check sends
  a push when a genuinely new matching home appears.

## Deploy on Vercel via GitHub
1. Push these files to the GitHub repo.
2. On vercel.com → Add New Project → import the repo.
3. Framework preset: **Other** (static). No build command, output = root.
4. Deploy. Every push to the production branch redeploys automatically
   (once the Vercel project is git-linked in the dashboard).

## Updates
Refreshed hourly by Muse research. Standing rule: after every refinement,
the live Vercel site and the GitHub repo are updated too — replace
`data.json` (and `index.html` when the design changes), redeploy and push.

Auto-deploy connected 2026-12-28: the Vercel project is git-linked to this
repo (production branch `main`), so every push to `main` deploys to
production automatically.

Pushes use a repo deploy key (Billu hourly push) via git-push.sh — no connector approval needed.

## Planned (Ansh, 2026-12-29) — do later
Group activity notifications: when someone likes/dislikes a saved home in a group, notify group members (push). Also notify on status change: visit planned / rejected / shortlisted.
