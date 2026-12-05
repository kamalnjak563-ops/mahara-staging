# Mahara staging

A separate build for load testing and pre-launch checks. It points at its own Supabase project
and holds synthetic data only. Nothing here is connected to the live site or the live database.

- `index.html`, `app.js`, `style.css` are the same build as production, so timings are comparable.
- `config.js` is the only difference: it holds the staging project URL and publishable key.
- `seed.mjs` fills the staging project with 30 synthetic seekers and 30 jobs. It needs the staging
  service role key in `SUPABASE_SERVICE_ROLE` and refuses to run against the production project ref.
- `loadtest.mjs` runs the 50-concurrent-user test against this site.

Production project ref: nwhlxlbcsupynpishlbx (never a target here).
