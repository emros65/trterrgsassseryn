-- Game Vault: repair database privileges for the admin Edge Function.
-- Run this in Supabase Dashboard -> SQL Editor -> New query.
--
-- IMPORTANT:
-- The website must keep using the anon/publishable key for public reads.
-- The game-vault-admin Edge Function must use the SERVICE ROLE key on its
-- server side for add_game, update_game and delete_game. Never put that key
-- in index.html or any browser JavaScript.

GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;

-- Public visitors can read the catalogue, but cannot write to it.
GRANT SELECT ON TABLE public.games TO anon, authenticated;
REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
  ON TABLE public.games FROM anon, authenticated;

-- Only the server-side service role gets write privileges.
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.games TO service_role;

-- If the games table uses an auto-incrementing serial/identity sequence,
-- allow the service role to generate IDs.
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_role;

-- Keep RLS enabled. The service_role key bypasses RLS; do not add a public
-- INSERT policy just to make the admin form work.
ALTER TABLE public.games ENABLE ROW LEVEL SECURITY;

-- Confirm current grants after running:
SELECT grantee, privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'public'
  AND table_name = 'games'
ORDER BY grantee, privilege_type;
