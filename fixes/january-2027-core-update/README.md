# January 2027 core update fix pack (17 December 2026)

Prepared from the blog audit "Juicy Designs blog audit before the January 2027 core update" (Claude Doc, 17 Dec 2026). Google's January 2027 core update started on 16 December 2026 and is still rolling out.

## What merging this pull request changes live

Only the root discovery files, and only if cPanel Git deployment is working (`.cpanel.yml`):

| File | Change |
|---|---|
| `facts.json` | Removes the AggregateRating block (4.9 from 214) and the review sentence from the organisation description |
| `llms.txt`, `llm.txt` | Removes the 214-review claim and the bare 4.8x ROAS and 240% growth claims |

In August, `scripts/check-deploy.sh` found 9 of 12 discovery files missing on production despite a green deploy, so run it after merging.

Nothing in this folder deploys. The blog pages are not built from this repository: apply the files below on the server or in the site admin.

## Apply now (week one)

| Order | File | Where | What it does |
|---|---|---|---|
| 1 | `template-fixes.md` | Site theme / blog template | Removes the review claim, fixes bios, bylines, dates, CTA price and schema on every post |
| 2 | `htaccess-core-update.txt` | Top of `public_html/.htaccess` | 410 Gone on 4 competitor-alternatives posts; `X-Robots-Tag: noindex, follow` on 45 self-ranked agency lists |
| 3 | `meta-description-fixes.csv` | Post SEO settings | New meta descriptions where the website cost text was copied onto 8 unrelated posts, plus one schema keyword fix |
| 4 | `title-changes.csv` | Post title tags (and H1 where it carries the year) | Takes "2026" out of 21 titles; URLs do not change |
| 5 | `in-body-claims.csv` | Post editor | 47 posts with review, price or proof claims, or factual issues in the body, each with its main fix |

Also remove the 4 alternatives posts and the 45 agency lists from the blog sitemap and from internal links, and request recrawl of a few in Search Console.

The five agency lists already rewritten (Cape Town web design, Cape Town SEO, best SEO agencies SA, top digital marketing agencies SA, marketing calendar) are not in these lists: publish those rewrites instead.

## Do NOT apply until the core update has finished rolling out

- `after-rollout-301s.csv`: 49 merges into stronger posts.
- 301s for the 45 noindexed agency lists to their matching service pages.
- The prune pass (57 posts with no impressions since 25 August) listed in the audit CSV.

Waiting keeps the effect of each change measurable and avoids moving URLs mid-rollout.

## Verify after applying

```bash
./scripts/check-core-update-fixes.sh
```

It checks the 410s, the noindex header on every agency list, and that the review claim is gone from a sample of posts.

## Still open

- The rate card (R1,800 Starter vs R5,500 programmes). Prices in post bodies and in `llms.txt` (`Packages from R5,000/mo`, seven places) stay until it is settled.
- The real Google review count today.
- The audit could not confirm which CMS renders the live blog: the repo docs say WordPress, but `/wp-json/` and `/feed/` did not respond on 17 Dec. The .htaccess rules work either way.
