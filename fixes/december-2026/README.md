# December 2026 audit fix pack (16 Dec 2026)

Companion to `RECOVERY-ACTIONS.md` / `AUGUST-ADDENDUM.md`. Nothing here is live until applied in WordPress/cPanel.
Context: the 906 noindexed glossary/location pages are the deliberate July triage — leave them.

| Priority | File | Where to apply |
|---|---|---|
| 1 | `research-page-placeholders.md` | [WP] research page + "undefined" on /pricing/ |
| 2 | `sitemap-additions.xml` + `orphan-and-link-fixes.md` | [WP] sitemap plugin / hub pages |
| 3 | `homepage-schema-december.md` | [WP] homepage schema output |
| 4 | `htaccess-december.txt` + `duplicate-pages-consolidation.csv` | [cPanel] .htaccess |
| 5 | `orphan-pages.csv` | [WP] internal links |
| 6 | Blog index pagination (see `orphan-and-link-fixes.md`) | [WP] |

Open items not fixed by files: INP (Core Web Vitals field data shows "FAILED" 2 of 3 with no INP value - check Search Console CWV report),
homepage meta description still claims "4.9 stars from 214 reviews" (substantiate or remove), CSP still allows 'unsafe-inline',
no /.well-known/security.txt, GA4 bot-traffic issue in AUGUST-ADDENDUM A1.
