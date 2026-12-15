BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "debt_record" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "personName" text NOT NULL,
    "personPhone" text,
    "direction" text NOT NULL,
    "principalMinor" bigint NOT NULL,
    "repaidMinor" bigint NOT NULL DEFAULT 0,
    "reason" text NOT NULL,
    "note" text,
    "occurredAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "dueDate" timestamp without time zone,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "debt_record_user_idx" ON "debt_record" USING btree ("userId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "debt_repayment" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "debtId" bigint NOT NULL,
    "amountMinor" bigint NOT NULL,
    "note" text,
    "paidAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "debt_repayment_user_debt_idx" ON "debt_repayment" USING btree ("userId", "debtId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "spend_transaction" ADD COLUMN "toWalletId" bigint;

--
-- MIGRATION VERSION FOR demo
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('demo', '20261215105544873-add-udhar-and-transfers', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261215105544873-add-udhar-and-transfers', "timestamp" = now();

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
