# Leo Club of St. Joseph's College website

A responsive multi-page public website and a separate members portal shell.

## Public pages
- `index.html` — Home
- `about.html` — About Us
- `projects.html` — Projects (publicly approved projects only)
- `team.html` — Our Team
- `contact.html` — Contact

## Assets and portal
- `assets/` — shared styles, scripts and the official club badge (`leo-club-logo.webp`)
- `portal/` — private portal front-end shell (authentication still needs Supabase configuration)
- `supabase/schema.sql` — initial database schema

## GitHub Pages
Upload the contents of this folder to the root of your repository, preserving the folder structure. In Settings → Pages, deploy from the `main` branch and `/ (root)`.

## Before launch
Replace the placeholder contact email in `contact.html` with the club's official email. The members portal is not yet connected to Supabase; do not treat the current login screen as production authentication.
