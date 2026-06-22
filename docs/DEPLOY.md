# Deployment instructions (placeholders — replace tokens with your real values)

## Summary
- Build: npm run build
- Publish output: dist (Vite default)
- CI will deploy to Netlify using GitHub Actions if NETLIFY_AUTH_TOKEN & NETLIFY_SITE_ID are set.

## Required GitHub Secrets (Repository → Settings → Secrets → Actions)
- NETLIFY_AUTH_TOKEN  — Netlify personal access token (to allow CLI deploy)
- NETLIFY_SITE_ID     — Netlify site ID for the site to deploy
- GEMINI_API_KEY
- SHIPENGINE_API_KEY
- VITE_GOOGLE_MAPS_PLATFORM_KEY
(Optionally add SENTRY_DSN, DATABASE_URL, OAUTH_CLIENT_ID/SECRET)

## Quick local steps
1. Clone & checkout the branch:
   git clone <your-github-repository-url>
   cd ShipFargo-Mail
   git checkout extract/label-generator

2. Install & run locally:
   npm ci
   cp .env.example .env
   # edit .env locally to add real keys (DO NOT commit)
   npm run dev
   # open http://localhost:3000

3. Build & start (production-ish)
   npm run build
   npm run start

## Netlify (manual deploy via CLI)
1. Install netlify-cli: npm i -g netlify-cli
2. Login: netlify login
3. Link site: netlify link  (interactive) OR netlify init --name shipfargo-mail
4. Set env vars via Netlify UI (Site → Site settings → Build & deploy → Environment)
   - GEMINI_API_KEY, SHIPENGINE_API_KEY, VITE_GOOGLE_MAPS_PLATFORM_KEY, APP_URL
5. Deploy:
   npm run build
   netlify deploy --dir=dist --prod
