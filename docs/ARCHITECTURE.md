# SpendWise AI — System Architecture

## 1. Overview
SpendWise AI is a full-stack student personal finance platform built with **Flutter** (`demo_flutter`), **Serverpod 4.2** (`demo_server`), **PostgreSQL**, and **Google Gemini** (server-side only).

## 2. Core Principles
- **Integer Minor Units**: All monetary amounts are stored and calculated in integer minor units (e.g., paise for `INR`) to eliminate floating-point rounding errors.
- **Backend Source of Truth**: Wallet balances, Safe-to-Spend, Udhar receivables/payables, group settlements, and cash flow forecasts are computed on the server.
- **Strict User Isolation**: Every protected endpoint calls `requireUserId(session)` and scopes all database queries by `session.authenticated.userIdentifier`.
- **Financial Concept Separation**:
  - `Available Cash` = sum of user wallet balances.
  - `Receivables` = Udhar money others owe the user (never added to available cash).
  - `Payables` = Udhar money the user owes others (never silently netted against receivables).
- **Atomic Financial Writes**: Multi-step mutations (transactions + wallet updates, Udhar repayments, bill payments + recurring next bill, group expense + shares) run inside `session.db.transaction(...)`.

## 3. Modules
- **Auth & Profile**: Serverpod Email IDP (one-time code), JWT token manager, per-user profile & multi-wallet setup.
- **Transactions**: Income, Expense, Refund, and Wallet-to-Wallet Transfer (transfers do not inflate income/expense).
- **Udhar (Personal Debts)**: Lent (`receivable`) and Borrowed (`payable`) records with partial repayments, overpayment guards, overdue status, and people-wise profiles.
- **Group Expense Splitting**: Dashboard and Profile provide entry points for creating/joining groups and opening shared bills; group detail supports adding members and shared expenses with equal/custom splits, reviewing balances, and recording settlements. Account-backed members display their current profile name, while manually added guests keep their group-specific name. Deterministic greedy minimum-transfer suggestions use `computeMinimumSettlements`.
- **Planning & Student Finance**: Category budgets, recurring bills with duplicate prevention, subscriptions, and savings goals.
- **AI Coach & Receipt OCR**: Server-side `AiService` (Gemini `gemini-2.5-flash` with deterministic fallbacks) grounded in the user's real financial snapshot.
- **Cash Flow Forecast**: Baseline projection using logged burn rate, unpaid bills, active subscriptions, and separate Udhar dues.
