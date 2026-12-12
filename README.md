# Dimensional Legacy: Boss Rush – hosting package

One source of truth: `index.html` is the whole game (the website landing page lives inside it).

## Option A – GitHub Pages (automatic deploy on every push)
1. Create a GitHub repo, upload all files of this folder (keep `.github/workflows/pages.yml`).
2. Repo > Settings > Pages > Source: **GitHub Actions**.
3. Every push to `main` redeploys. Your URL: `https://<user>.github.io/<repo>/`.

## Option B – Netlify / Cloudflare Pages / Vercel
Connect the same GitHub repo, build command empty, output directory `.`
`_headers` / `vercel.json` already disable caching for index.html and version.json.

## Updating the game
Replace `index.html` with the new version, run `./stamp.sh 2.2`, commit and push.
Players who already have the page open see "new build available, reload" in the main menu
(the game compares its BUILD with `version.json`).

Saved progress lives in the player's browser (localStorage) and survives updates.

Deployment-Test – Dimensional Legacy Boss Rush
