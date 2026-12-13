# GymFlow — local MVP

Requirements: Node.js 22+, npm, PostgreSQL and pgAdmin 4. No cloud database required.

1. In pgAdmin, connect to your local PostgreSQL server. Open Query Tool on the postgres database and execute `CREATE DATABASE gymflow;`.
2. Open Query Tool on the new gymflow database and execute the contents of `backend/sql/schema.sql` once.
3. In a terminal inside backend, run `npm install`. Copy `.env.example` to `.env` (Windows PowerShell: `Copy-Item .env.example .env`). Set DATABASE_URL to your local credentials (URL-encode special password characters) and set JWT_SECRET to a random secret of at least 32 characters. Generate one with `node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"`. Run `npm run dev`.
4. In another terminal inside frontend, run `npm install`. Copy `.env.example` to `.env.local` (PowerShell: `Copy-Item .env.example .env.local`). Run `npm run dev`.
5. Open http://localhost:3000 (use localhost consistently). Create a gym owner account. Add a member and plan, assign a subscription, record a payment, and check in an active member. Dashboard data comes from PostgreSQL. API health: http://localhost:5000/api/health.

Features: owner registration/login/logout, gym-scoped data, member and plan creation/editing, subscription creation/renewal and computed expiry, partial payment recording with balance checks, attendance once per day, dashboard revenue chart, responsive UI. Plan duration is in days and expiry date is exclusive. Payments are recorded manually, not processed online. Membership activation is date-based, independent of payment. Renewals preserve history; overlapping subscriptions are not prohibited. No staff roles, deletion, password recovery, exports, or production deployment in this MVP. Configure HTTPS, backups, stricter validation, pagination, tests and session revocation before production. Database dates use server timezone.

Verification: backend JavaScript syntax checked with Node. Dependencies were not installed and no live PostgreSQL or browser integration test was performed. Frontend build is unverified. No sample accounts or data are inserted.

## Modular backend
Routes are in `backend/src/routes/index.js`, controllers handle HTTP, services own SQL and business logic, and `src/db.ts` exports the shared pool. `tsx` runs the mixed JS/TS backend. Run `npm install` again before `npm run dev`. Existing schema and API paths are unchanged.
