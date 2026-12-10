# Oli Ohh at The Sorbet Soirée · Spin the Wheel

Static site (GitHub Pages) + Supabase (project "Carnival", Mumbai).

| Page | Who | Sign-in |
|---|---|---|
| `index.html` | Players | Email code (Supabase Auth OTP) |
| `dashboard.html` | Oli Ohh team | Username + password |
| `redeem.html` | Stall staff | Email code + staff PIN |

- Prize draw, limits, coupons and anti-cheat all run inside the database (`supabase/schema-supabase.sql`). Editing the HTML cannot change who wins.
- `vendor/carnival-supabase-2.120.0.mjs` is supabase-js 2.120.0 bundled with a small adapter, served from this site so phones don't depend on a CDN.
- The publishable key in the HTML is meant to be public. Never put the staff PIN, the dashboard password or the secret key in this repo.
