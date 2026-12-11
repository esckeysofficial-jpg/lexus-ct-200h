# Working on this repo

## Dev first, then prod
- `dev` branch -> dev preview: https://esckeysofficial-jpg.github.io/lexus-ct-200h/dev/
- `main` branch -> prod (the real app): https://esckeysofficial-jpg.github.io/lexus-ct-200h/

Open pull requests for app changes against **`dev`**, not `main`. Merging into `dev` deploys the dev preview
(about a minute). When Andrey has checked the preview and says it's good, open a pull request from `dev` into
`main`; merging it promotes the change to prod. Don't merge into `main` without his approval.

The dev build (`sh web/build.sh _site/dev dev`) uses separate data: storage keys with a `-dev` suffix on the
device, and the Firestore collection `logs-dev` instead of `logs`. It shows a red "DEV PREVIEW" badge.
