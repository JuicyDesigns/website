# Internal-link and sitemap fixes

## 25 orphan pages
`orphan-pages.csv` lists indexable pages (10 industry/service, 15 city variants) that no sitemap page links to.
Some already get impressions (e.g. /services/branding-boksburg/, /services/agriculture-marketing/) so they are real.
Link each from its parent service page and from the relevant city/industry hub; or, if they are thin, add them
to the noindex list like the July triage did.

## Sitemap
1. Merge `sitemap-additions.xml` (41 URLs: 40 blog posts + /services/ai-search-optimisation/) into the blog/services
   sitemaps. At least one of them (/blog/ai-overviews-seo/) is reported by Search Console as "URL is unknown to Google".
2. `sitemap-resources.xml` is submitted in Search Console but is **not listed in sitemap.xml**, and shows 2 warnings.
   It lists six `/resources/blogs/...` URLs WITHOUT a trailing slash; on 16 Dec 2026 their responses were inconsistent
   (some 200, some 301 to the slash version, some 404 on the slash version). Decide the canonical form for these six pages,
   redirect the other form, list only final URLs, and add the file to sitemap.xml.
3. Do NOT add the research page until `research-page-placeholders.md` is resolved.

## Internal links still pointing at redirects
`/services/google-search-advertising/` is a 301 to `/services/google-ads/` but is still linked internally — update those links.

## Titles / descriptions (correction to the first audit pass)
Raw HTML counts `&amp;` as 5 characters. Decoded, only one title is over 60 characters
(`/research/south-african-search-advertising-benchmarks-2026/`, 64) and no description is over 160.
Shorten that one title; ignore the rest.

## Blog index
`/blog/` is a single 1.18 MB page that lists all ~780 posts, and `/blog/page/2/` is 404.
In WordPress: paginate the archive (e.g. 24 posts per page) with `rel=prev/next` links or add category filters;
keep `/blog/` self-canonical. Target < 200 KB HTML.
