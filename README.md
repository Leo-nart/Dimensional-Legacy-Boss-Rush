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

## Online lobby list + international ranking (optional backend)
The game works without a backend (room codes + local ranking). For the public lobby list and the
international "fastest run" ranking you need a tiny database. Free option: Firebase Realtime Database.
1. console.firebase.google.com > create project > Build > Realtime Database > create (any region).
2. Rules tab, paste:
```
{"rules":{".read":true,
 "lb":{".indexOn":["t"],".write":true},
 "rooms":{".indexOn":["ts"],".write":true}}}
```
   (Open write access means anyone could post fake times. For a serious ranking, add a small
   server that validates runs. Start with this to test.)
3. Copy the database URL (https://YOUR-PROJECT-default-rtdb.<region>.firebasedatabase.app).
4. In `index.html` find `const NETDB='';` and put the URL between the quotes. Commit + push.
5. Open the game: ONLINE shows the lobby list, RANKING shows the international ranking.

Rooms older than 30 s disappear automatically (hosts refresh every 10 s).
