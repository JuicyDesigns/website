# Homepage JSON-LD fixes (16 Dec 2026)

Validated with the Rich Results profile checker against https://www.juicydesigns.co.za/ .
0 schema.org errors, but 2 invalid carousels and 4 smaller warnings. Apply in the theme/schema
plugin that outputs the homepage `<script type="application/ld+json">` block.
Confirms the July fix held: there is **no** `aggregateRating`/`review` on the homepage any more.

## 1. "Latest Digital Marketing Insights" ItemList — 3 critical errors
Each `ListItem.item` (a `BlogPosting`) has no `name`. Google's carousel needs one. Add `name`
equal to `headline` on every item:

```json
{ "@type": "ListItem", "position": 1,
  "item": { "@type": "BlogPosting",
            "name": "SEO vs Google Ads: which is right for your Pretoria business?",
            "headline": "SEO vs Google Ads: which is right for your Pretoria business?",
            "url": "https://www.juicydesigns.co.za/blog/seo-vs-google-ads-pretoria/" } }
```
(Repeat for items 2 and 3.) If this carousel is not worth maintaining, delete the whole ItemList — the
visible blog cards already expose the links.

## 2. "Main Navigation" ItemList — 6 critical errors
Entries are typed `SiteNavigationElement` inside an `ItemList`, which Google reads as a carousel.
**Delete this ItemList.** Google ignores `SiteNavigationElement` for ranking and the nav is plain HTML links.

## 3. OfferCatalog (`#services`)
`provider` is not a valid property on `OfferCatalog`. Delete this line:
```json
"provider": {"@id": "https://www.juicydesigns.co.za/#organization"}
```
The relationship already exists if the Organization node has `"hasOfferCatalog": {"@id": ".../#services"}` —
if it does not, add that to the Organization node instead.

## 4. LocalBusiness (`#organization`)
- `geo`: latitude/longitude have 4 decimals (-25.7549, 28.3186), roughly 10 m of error is fine but Google asks
  for 5+. **Copy the exact coordinates from the Google Business Profile / Maps pin** — do not round up by hand.
- `foundingDate`: `"2015"` -> a full ISO date (`"2015-MM-DD"`) using the real incorporation date from CIPC.

## 5. Keep / ignore
- FAQPage markup is valid but Google stopped showing FAQ rich results on 7 May 2026. Keep it only if the same
  questions are visible on the page; it is not worth expanding.
- Single-item BreadcrumbList on the homepage: harmless, ignore.

## Verify
Re-run the URL through https://search.google.com/test/rich-results , then Request Indexing on the homepage.
