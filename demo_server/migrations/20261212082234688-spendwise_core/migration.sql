BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_notification" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "title" text NOT NULL,
    "message" text NOT NULL,
    "type" text NOT NULL DEFAULT 'system'::text,
    "isRead" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "notification_user_idx" ON "app_notification" USING btree ("userId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "budget" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "categoryId" bigint,
    "monthKey" text NOT NULL,
    "limitMinor" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "budget_unique_idx" ON "budget" USING btree ("userId", "monthKey", "categoryId") NULLS NOT DISTINCT;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "chat_message" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "role" text NOT NULL,
    "content" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "chat_user_idx" ON "chat_message" USING btree ("userId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "expense_category" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "name" text NOT NULL,
    "icon" text NOT NULL DEFAULT 'category'::text,
    "colorHex" text NOT NULL DEFAULT '#146B4A'::text,
    "monthlyLimitMinor" bigint,
    "kind" text NOT NULL DEFAULT 'expense'::text,
    "isDefault" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "category_user_idx" ON "expense_category" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "expense_share" (
    "id" bigserial PRIMARY KEY,
    "expenseId" bigint NOT NULL,
    "memberId" bigint NOT NULL,
    "amountMinor" bigint NOT NULL,
    "isSettled" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "share_expense_idx" ON "expense_share" USING btree ("expenseId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "financial_insight" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "severity" text NOT NULL DEFAULT 'info'::text,
    "isDismissed" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "insight_user_idx" ON "financial_insight" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "group_member" (
    "id" bigserial PRIMARY KEY,
    "groupId" bigint NOT NULL,
    "userId" uuid,
    "displayName" text NOT NULL,
    "email" text,
    "isOwner" boolean NOT NULL DEFAULT false,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "member_group_idx" ON "group_member" USING btree ("groupId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "group_settlement" (
    "id" bigserial PRIMARY KEY,
    "groupId" bigint NOT NULL,
    "fromMemberId" bigint NOT NULL,
    "toMemberId" bigint NOT NULL,
    "amountMinor" bigint NOT NULL,
    "note" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "settlement_group_idx" ON "group_settlement" USING btree ("groupId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "recurring_bill" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "name" text NOT NULL,
    "amountMinor" bigint NOT NULL,
    "dueDate" timestamp without time zone NOT NULL,
    "frequency" text NOT NULL DEFAULT 'monthly'::text,
    "reminderDaysBefore" bigint NOT NULL DEFAULT 3,
    "isPaid" boolean NOT NULL DEFAULT false,
    "lastPaidAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "bill_user_due_idx" ON "recurring_bill" USING btree ("userId", "dueDate");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "savings_goal" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "name" text NOT NULL,
    "targetMinor" bigint NOT NULL,
    "savedMinor" bigint NOT NULL DEFAULT 0,
    "targetDate" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'active'::text,
    "emoji" text NOT NULL DEFAULT 'target'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "goal_user_idx" ON "savings_goal" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "shared_expense" (
    "id" bigserial PRIMARY KEY,
    "groupId" bigint NOT NULL,
    "paidByMemberId" bigint NOT NULL,
    "createdByUserId" uuid NOT NULL,
    "description" text NOT NULL,
    "amountMinor" bigint NOT NULL,
    "splitType" text NOT NULL DEFAULT 'equal'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "shared_expense_group_idx" ON "shared_expense" USING btree ("groupId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "spend_group" (
    "id" bigserial PRIMARY KEY,
    "ownerUserId" uuid NOT NULL,
    "name" text NOT NULL,
    "inviteCode" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "spend_group__inviteCode__unique_idx" ON "spend_group" USING btree ("inviteCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "spend_transaction" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "walletId" bigint,
    "categoryId" bigint,
    "amountMinor" bigint NOT NULL,
    "type" text NOT NULL DEFAULT 'expense'::text,
    "description" text NOT NULL,
    "merchant" text,
    "note" text,
    "occurredAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "receiptUrl" text
);

-- Indexes
CREATE INDEX "transaction_user_date_idx" ON "spend_transaction" USING btree ("userId", "occurredAt");
CREATE INDEX "transaction_category_idx" ON "spend_transaction" USING btree ("categoryId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "subscription" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "name" text NOT NULL,
    "amountMinor" bigint NOT NULL,
    "nextBillingDate" timestamp without time zone NOT NULL,
    "frequency" text NOT NULL DEFAULT 'monthly'::text,
    "status" text NOT NULL DEFAULT 'active'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "subscription_user_idx" ON "subscription" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "displayName" text NOT NULL DEFAULT 'Student'::text,
    "email" text,
    "college" text,
    "monthlyIncomeMinor" bigint NOT NULL DEFAULT 0,
    "currencyCode" text NOT NULL DEFAULT 'INR'::text,
    "onboardingComplete" boolean NOT NULL DEFAULT false,
    "financialGoal" text,
    "riskTolerance" text NOT NULL DEFAULT 'balanced'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_profile__userId__unique_idx" ON "user_profile" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "wallet" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "name" text NOT NULL,
    "type" text NOT NULL DEFAULT 'cash'::text,
    "balanceMinor" bigint NOT NULL DEFAULT 0,
    "isDefault" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "wallet_user_idx" ON "wallet" USING btree ("userId");


--
-- MIGRATION VERSION FOR demo
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('demo', '20261212082234688-spendwise_core', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261212082234688-spendwise_core', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
