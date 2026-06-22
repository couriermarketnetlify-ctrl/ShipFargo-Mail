## Deployment

This project can be deployed to Netlify (frontend) or as a Docker container for a Node host.
- Build: `npm run build`
- Publish directory: `dist`
- CI: GitHub Actions (`.github/workflows/deploy-netlify.yml`) deploys to Netlify when secrets are configured.
See `docs/DEPLOY.md` for full instructions and placeholders (do not store real secrets in the repo).
npm run build

Start production mode:

npm run start

Available Commands

Command| Description
npm run dev| Start development server
npm run build| Create production build
npm run start| Start production server
npm run lint| Check project errors

Project Structure

courier-label-generator/
│
├── src/
│   ├── components/
│   ├── pages/
│   ├── lib/
│   ├── App.tsx
│   └── main.tsx
│
├── server.ts
├── package.json
├── .env.example
├── README.md
└── .github/
    └── workflows/

Environment Variables

Variable| Purpose
GEMINI_API_KEY| Enables AI features
SHIPENGINE_API_KEY| Enables shipping carrier services
VITE_GOOGLE_MAPS_PLATFORM_KEY| Enables map features
APP_URL| Application URL

Deployment

This project can be deployed using:

- GitHub Actions
- Vercel
- Netlify
- Railway
- Any Node.js hosting provider

Before deployment:

1. Add environment variables to your hosting dashboard.
2. Never upload ".env" files publicly.
3. Keep API keys private.

Security

Important:

- Do not commit API keys.
- Use GitHub Secrets for production.
- Rotate keys if accidentally exposed.

License

Add your preferred open-source license before publishing.

Support

When reporting issues, include:

- Error message
- Operating system
- Node.js version
- Steps to reproduce the problem
