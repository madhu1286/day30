# DAY30 — Personal Productivity Tracker

A lightweight, responsive 30-day habit and task tracker. No build step or framework required.

## Run locally
- Open `index.html` directly in Chrome, or
- Run `python -m http.server 5500` in this folder and visit http://localhost:5500

## Deploy to Vercel
1. Create a GitHub repository and upload all files in this folder.
2. In Vercel choose **Add New → Project**, import the repository.
3. Framework Preset: **Other**. Build command: leave blank. Output Directory: `.`.
4. Click Deploy.

## Data storage
This starter version saves data in the browser's `localStorage`. It persists on the same browser/device, but it is not a cloud database and does not sync between devices or browsers. Export a JSON backup regularly using the download icon. For multi-device login and cloud sync, connect Supabase (Auth + Postgres) in a next version.

## Notes
- The challenge starts on the date you first open the app.
- This is a personal tracker, not a medical or scientifically validated focus measurement. Focus score is today's task completion percentage.
- Use the download icon for export. Right-click it to import a backup.

## Supabase cloud sync (v2)
1. Create a project at supabase.com, then run `supabase.sql` in the SQL Editor.
2. Put your Project URL and anon key in `config.js`.
3. In Supabase: Authentication -> URL Configuration, set Site URL to your Vercel URL and add it under Redirect URLs.
4. Redeploy to Vercel. Click the round avatar button (top right) to sign in.
