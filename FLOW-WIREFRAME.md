# Rent home find — Proper Flow & Wireframe (v2)
Prepared 2026-12-28. Status: awaiting Ansh approval before build.
Reset plan: delete ALL existing groups + shared saved/votes + personal saved selection, start fresh. Listings (78) untouched.

## Core idea (Ansh, 2026-12-28)
Groups are purpose buckets for saved homes. Example: a home for my own hunt -> save into "Home hunt" group. A home related to something/someone else -> save into a second group. Saving flow must make choosing the group obvious at save time.

## Principles
1. No browser popups (prompt/alert). All actions in glass bottom-sheets.
2. Profile once: display name set in Account, used everywhere ("by Ansh").
3. One active group at a time; star always saves to active group; active group always visible.
4. Every destructive action: confirmation sheet naming what is deleted.
5. No blank gaps, no truncated text, compact header.

## Screens (bottom glass navbar: Homes / Saved / Groups / Account)
### Homes
[Rent home find.        Updated 2:15 PM · Next check 3:27 PM  (theme)]
[BHK chips + view toggle]
[Search full width]
[Area][Budget][Owner][Family]
[Cards immediately below filters — no gap]
Star on card -> saves to active group (toast: "Saved to Our homes" + Undo)
If no group yet: star -> sheet "Create your first group" (name prefilled Our homes) or Save to Personal.

### Saved
[Saved — <active group name>            Share]
[Chips: Personal | Group A | Group B | + New]
[Cards with by-name, vote, status]
Empty state: illustration text + "Browse homes" button.

### Groups
[Your groups                         + Create]
[Group card: name, members avatars/names, N saved, code]
  [Open] [Copy invite] [⋯ Rename / Leave / Delete]
Create -> glass sheet: Group name, [ ] Copy my personal saved (N), Create button.
  Duplicate name -> inline error, no group created.
Join -> glass sheet: enter code, Join. Invalid code inline error.
Delete (owner): sheet "Delete 'Family'? N saved homes and votes removed for all members." [Cancel][Delete]
Leave (member): sheet confirmation. Owner leaving with members -> must delete or transfer (v1: delete only, message shown).

### Account
[Avatar initial + Display name (editable, Save)]
[Email + Sign out / Sign in]
[Theme toggle] [My groups summary -> Groups tab] [Sync status]

## Data rules
- profiles: display_name global (household_members synced on save).
- households: owner = creator; only owner deletes/renames; members leave.
- shared_saved/votes cascade on group delete.
- Personal saved separate, never auto-merged; copy only if checkbox chosen.
- Active group persisted per device; if deleted, fall back Personal.

## Reset execution (after approval)
1. SQL: delete from households (cascade members/shared/votes); delete saved_homes rows for Ansh.
2. Site: clear localStorage saved/active group on load via version flag.
3. Build v2 flow, deploy Vercel + GitHub, verify.
