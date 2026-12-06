-- 005: who may sign in, and with what role (session 6, 06-12-2026)
--
-- People sign in with Google (Supabase Auth). The backend lets in only the
-- emails listed here and active. Roles: viewer < operator < accountant < admin.
-- The first admin is added by hand in the database, never in this file
-- (the repository is public).

CREATE TABLE IF NOT EXISTS public.app_users (
    user_id      serial PRIMARY KEY,
    email        varchar(255) NOT NULL,
    full_name    varchar(255),
    role         varchar(20) NOT NULL CHECK (role IN ('viewer', 'operator', 'accountant', 'admin')),
    is_active    boolean NOT NULL DEFAULT true,
    created_by   varchar(255),
    created_at   timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_by   varchar(255),
    updated_at   timestamp without time zone,
    last_seen_at timestamp with time zone
);
CREATE UNIQUE INDEX IF NOT EXISTS app_users_email_key ON public.app_users (lower(email));

-- Only the backend (database owner) reads it; nothing through the public API
ALTER TABLE public.app_users ENABLE ROW LEVEL SECURITY;

-- Who made an entry, on the transaction tables that did not record it
ALTER TABLE public.purchases      ADD COLUMN IF NOT EXISTS created_by varchar(255);
ALTER TABLE public.batch          ADD COLUMN IF NOT EXISTS created_by varchar(255);
ALTER TABLE public.oil_cake_sales ADD COLUMN IF NOT EXISTS created_by varchar(255);
