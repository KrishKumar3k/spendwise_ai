# SpendWise AI

An AI-powered personal finance app for students. Flutter frontend, Serverpod 4.2 backend, PostgreSQL, and server-side Gemini.

## What it does

- Email one-time-code sign-in with per-user data isolation.
- Dashboard with safe-to-spend, monthly cash flow, category breakdown, budgets, upcoming bills, recent activity, and AI insights.
- Expense/income ledger with filters, editing, deleting, and receipt OCR.
- Budgets, recurring bills, subscriptions, savings goals, and shared group expenses.
- AI coach chat and spending insights generated from the signed-in user's data.

## Project layout

- `demo_flutter/` - Flutter app (Material 3, Riverpod, GoRouter).
- `demo_server/` - Serverpod API, auth, finance services, AI service, migrations.
- `demo_client/` - generated client (do not edit).
- `docs/` - optional project documentation.

## Run locally

```powershell
serverpod runner start --directory demo_server
```

The runner applies migrations, starts PostgreSQL, the API on `http://localhost:8080`, and starts the Flutter web app. Sign in with any email and use the verification code printed in the server log.

## AI configuration

The backend looks for the Gemini key in this order:

1. `GEMINI_API_KEY` environment variable
2. Serverpod password `geminiApiKey`

For local use, set the environment variable before starting the server. Without a key, AI features return deterministic fallback responses so the rest of the prototype remains usable.

## Deploy to Serverpod Cloud

The server package includes `scloud.yaml` and a pre-deploy hook that regenerates code and builds the Flutter web app into `web/app`.

```powershell
cd demo_server
serverpod cloud launch
serverpod cloud password set geminiApiKey
```

The first command signs in, creates or links the `spendwise-ai` project, and deploys. If that project ID is already taken, create one with `serverpod cloud project create <your-id> --plan starter --enable-db` and update `projectId` in `demo_server/scloud.yaml`. Set the Gemini password before the demo so AI coaching runs against the real model.

After the first deploy, `.github/workflows/deploy.yml` deploys pushes to the `deploy` branch. Add `SERVERPOD_CLOUD_TOKEN` as a repository secret.

## Verify

```powershell
dart analyze demo_flutter
dart analyze demo_server
flutter build web --base-href /app/
```

## Notes

- Money is stored and calculated in integer minor units.
- Database writes go through Serverpod; the client never writes directly.
- Local reminder rows are surfaced in the in-app notification sheet. True OS push notifications are not wired in this prototype.
