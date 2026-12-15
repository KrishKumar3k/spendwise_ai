# SpendWise AI — Split Deployment Guide (Vercel + Free Docker/Postgres)

## Architecture
- **Frontend (`demo_flutter` Web)**: Hosted on **Vercel** (free Hobby tier, global CDN, SPA routing via `vercel.json`).
- **Backend (`demo_server` Docker)**: Hosted on **Render** (using `render.yaml` & `demo_server/Dockerfile`), **Koyeb**, **Fly.io**, or any Docker host.
- **Database (PostgreSQL)**: **Neon** or **Supabase** free tier (or Render PostgreSQL).
- **Verification Emails**: **Resend** free tier (3,000 emails/month) via `EmailIdpConfigFromPasswords` in `demo_server/lib/server.dart`.

## Step 1: Database (Neon / Supabase)
1. Create a free PostgreSQL database on [Neon](https://neon.tech) or [Supabase](https://supabase.com).
2. Update `demo_server/config/production.yaml` `database:` host, port, name, and user to match your database, and set `SERVERPOD_PASSWORD_database` on your backend host.
3. Run migrations against your production DB (or pass `--apply-migrations` on server boot).

## Step 2: Backend on Render (Docker)
1. Connect your GitHub repo (`KrishKumar3k/spendwise_ai`) on [Render](https://render.com) -> **New Blueprint** (it will detect `render.yaml`).
2. Fill in the secret environment variables:
   - `SERVERPOD_PASSWORD_database`: your PostgreSQL password
   - `GEMINI_API_KEY`: your Google Gemini API key (optional; deterministic fallbacks work without it)
   - `RESEND_API_KEY`: your Resend API key (for sending real verification emails)
3. Note your deployed backend URL (e.g. `https://spendwise-ai-api.onrender.com`).
4. Update `demo_server/config/production.yaml` `apiServer.publicHost` to your Render domain.

## Step 3: Frontend on Vercel
1. Import `KrishKumar3k/spendwise_ai` on [Vercel](https://vercel.com).
2. Vercel automatically reads `vercel.json` and runs `scripts/vercel_build.sh`.
3. In Vercel **Project Settings -> Environment Variables**, add:
   - `SERVER_URL` = `https://spendwise-ai-api.onrender.com/` (include trailing slash)
4. Deploy! Your Flutter Web app will be live on `https://<project>.vercel.app`.
