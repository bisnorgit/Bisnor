# Bisnor PWA Worker

Serves the shared Windows/PWA HTML assets and proxies only allowlisted IranFlix catalog endpoints. It never proxies video streams.

Before the first deploy, set the API key as a Cloudflare secret (never commit it):

```powershell
npm install
npx wrangler secret put IRANFLIX_API_KEY
npm run check
```

Then deploy only after choosing the production hostname:

```powershell
npm run deploy
```

The shared web client lives in `platforms/web/app/`; the worker serves it as static assets and proxies only allowlisted API endpoints. The GitHub Pages hub in `platforms/web/site/` reads the latest release from the GitHub API.
