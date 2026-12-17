# Blog template fixes (apply in the site's theme or page builder)

These strings come from the shared blog template, so one edit clears them on all 781 posts. Text quoted below was read from the live pages on 17 December 2026.

## 1. Footer review line (every page)

- Remove: `★★★★★ Rated 4.9/5 from 214 Google reviews`
- Why: Google Places showed 3 reviews on 13 December 2026. `facts.json` says 214 were verified in May 2026, so the profile may have changed since; either way the live claim cannot be checked today.
- Put it back only with the count Google shows on the day, and update it when that count changes. No review schema (AggregateRating) on our own pages: Google treats self-served review markup on a business's own site as ineligible.

## 2. Author bio and "Written by" block

- Remove `4.9-star Google rating` from both author bios (Cobus and Wynand).
- Remove `15+ years digital marketing` unless it describes a person's own career length; the agency was founded in 2015.
- Use one client count everywhere. Pages show both `64+ clients` and `40+ SA clients`.
- Remove `Reviewed and updated April 2026` / `June 2026` style lines from the bio. The post's own updated date does that job.

## 3. Bylines, dates and article schema

- One author per post. The visible byline must match the BlogPosting `author` in the JSON-LD. On several posts the byline says Wynand while the schema author is Cobus.
- Show two dates only: published, and updated if the post really changed. Most posts show three to five dates, some with the update before the publish date.
- Drop `reviewedBy` from BlogPosting: it is not a schema.org property of BlogPosting and Google ignores it. If a reviewer matters, show it as visible text.
- Fill `articleBody` with the body, or leave it out. It currently holds only the headline.
- Keep one job title per person across posts (Cobus shows as CEO, Founder & Lead Strategist, and Founder & Digital Strategist).

## 4. Call to action block

- Replace `Packages from R5,000 per month` with a link to /pricing/ and no figure until the rate card is settled. The site menu shows R1,800, R5,500 and R6,000 starting prices; R5,000 is on none of them.

## 5. Decorative sources

- The "Sources" block lists DataReportal and Stats SA on most posts even when no figure in the post uses them. Show a source only when the post cites a figure from it.

## 6. Proof claims

- `4.8x average ROAS`: keep only with its method in the same sentence (facts.json gives one: weighted across 38 active Google Ads and Meta Ads accounts, January 2025 to April 2026). Remove where no method fits.
- `240% average traffic growth` and the unnamed dealership `312%` lead increase: remove unless a named, permitted case study backs them.

## 7. FAQ schema

- FAQ rich results stopped showing on 7 May 2026. The markup is harmless; no action needed.
