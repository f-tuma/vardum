-- Better Auth 1.7.3+ identifies accounts by provider_id and account_id again;
-- the required issuer column from 1.7.0-1.7.2 rejects its account inserts.
-- Drop the unique index before its column, as the 1.7 upgrade guide requires.
DROP INDEX "account_issuer_accountId_uidx";
--> statement-breakpoint
ALTER TABLE "account" DROP COLUMN "issuer";
--> statement-breakpoint
-- Column defaults follow the api-key plugin's generated schema; workspace keys
-- always write their rate limit explicitly.
ALTER TABLE "apikey" ALTER COLUMN "rate_limit_time_window" SET DEFAULT 60000;
--> statement-breakpoint
ALTER TABLE "apikey" ALTER COLUMN "rate_limit_max" SET DEFAULT 10000;
