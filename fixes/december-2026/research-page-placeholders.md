# URGENT: unfinished template text is live on the research page

URL: https://www.juicydesigns.co.za/research/state-of-digital-marketing-south-africa-2026/
Status: **indexed** in Google (inspected 16 Dec 2026), listed nowhere in the sitemaps.

## What is live
Visible body text still contains template tokens: `[DATA]` (many times), `[DATE RANGE]` (x3), `[METHOD]` (x2),
`[SECTORS]`, `[SOURCING]`. The Dataset JSON-LD also carries `"temporalCoverage": "[DATE RANGE]"` and a
description that says "Figures are pending until the survey closes".
Google flags the Dataset `license` as an invalid object type (it is a sentence, not a URL).

## Why it matters
An indexed, authoritative-looking "State of Digital Marketing 2026" page with placeholder numbers hurts trust
and E-E-A-T, right after a quality-related suppression (17 July 2026 recovery plan). It is the page most
likely to be cited by AI search.

## Fix (pick one)
A. **Fieldwork not finished:** set the page to `noindex,follow` (WordPress: Yoast/RankMath "Allow search engines
   to show this page = No") and remove the `Dataset` node from its JSON-LD until the data is real.
B. **Data is ready:** replace every token, set `temporalCoverage` to an ISO interval such as `2026-05-01/2026-06-30`,
   and change `license` to a URL (e.g. `https://creativecommons.org/licenses/by/4.0/`) or drop it.

## Other copy defects found while checking
- `/pricing/` visible text reads "...for small, **undefined** tasks..." in the Hourly rate paragraph — a template variable that did not render.
- `/blog/utm-tracking-best-practices/` shows `{{campaign.name}}` / `{{ad.id}}` — fine only if they are inside code blocks (they are examples).
