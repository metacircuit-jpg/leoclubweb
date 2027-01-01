# SJC Leo Hub

Official website and members' portal for the Leo Club of St. Joseph's College, District 306 D7.

## Project structure

- `index.html` — public-facing website
- `assets/site.css` — public website styles
- `assets/site.js` — public website interactions
- `portal/` — private members' portal
- `supabase/schema.sql` — initial database schema

## Local preview

Open `index.html` in a browser, or use a local static server.

## GitHub Pages

1. Upload the contents of this folder to the repository root.
2. In GitHub, open **Settings → Pages**.
3. Select **Deploy from a branch**, choose `main` and `/ (root)`.
4. Save and wait for the deployment.

The member portal is a scaffold only until Supabase authentication and role-based Row Level Security policies are configured. Do not publish private member data or credentials.

## Before launch

- Replace the placeholder contact email in `index.html`.
- Add approved club photos and official branding assets.
- Configure Supabase URL and publishable/anon key in `portal/portal.js`.
- Complete and test role-based RLS policies before adding real member accounts.
- Never put a Supabase service-role key or admin secret in frontend files.
