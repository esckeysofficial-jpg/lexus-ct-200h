# Hosting the service log as an app

The site is built from `service-log/` plus the files in `web/`, and deployed to
GitHub Pages by `.github/workflows/pages.yml` on every push to `main` or `dev`.

- Prod (branch `main`): https://esckeysofficial-jpg.github.io/lexus-ct-200h/
- Dev preview (branch `dev`): https://esckeysofficial-jpg.github.io/lexus-ct-200h/dev/

Changes land in `dev` first. Check them on the dev link, then merge `dev` into `main` to put them live.
The dev preview has its own data (on the device and in Firestore at `logs-dev/{uid}`), so testing there
never touches the real log. To try it with your real data, use **Download backup** in prod and
**Restore backup** in dev.

## 1. Turn on GitHub Pages (once)
Repository **Settings → Pages → Build and deployment → Source: GitHub Actions**.
The next push to `main` (or *Actions → Deploy app to GitHub Pages → Run workflow*) publishes the site.

Until Firebase is set up, the app works without sign-in and saves on each device only.

## 2. Firebase for Google sign-in and sync (free plan)
1. Open https://console.firebase.google.com → **Create a project** (any name, Analytics off).
2. **Build → Authentication → Get started → Sign-in method → Google → Enable**, choose your support email, Save.
3. **Authentication → Settings → Authorized domains → Add domain**: `esckeysofficial-jpg.github.io`.
4. **Build → Firestore Database → Create database** (production mode, a region near you, e.g. `europe-west`).
5. **Firestore → Rules**: paste the contents of `firestore.rules` from this repo, **Publish**. (Do this again whenever the file changes; the dev preview needs the `logs-dev` rule.)
6. **Project settings (gear) → General → Your apps → Web (`</>`)**: register an app (no Hosting needed) and copy the `firebaseConfig` object.
7. Put it in `web/firebase-config.js`:
   ```js
   window.FB_CONFIG = { apiKey: "…", authDomain: "….firebaseapp.com", projectId: "…", appId: "…" };
   ```
   These values are meant to be public; the Firestore rules keep each account's log private.

## 3. Install it
- **Android (Chrome):** open the address → menu → *Install app*.
- **iPhone (Safari):** Share → *Add to Home Screen*.
- **Windows / Mac (Chrome or Edge):** install icon at the right of the address bar.

## Moving your current data
In the Claude version press **Download backup**, then in the hosted app (signed in) press **Restore backup**.
