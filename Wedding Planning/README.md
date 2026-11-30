# The Wedding List — private shared checklist

A minimal React + Vite wedding checklist with Common, Groom, Bride and All tabs; main tasks and subtasks; status dropdowns; notes; editing/deleting; and live shared sync through Supabase.

## Preview without a backend
Run `npm install` then `npm run dev`. The app automatically opens in local Preview mode if Supabase credentials are not set. Preview changes only stay in memory and are not shared.

## Make it private and sync between two accounts
1. Create a Supabase project at https://supabase.com.
2. In Supabase SQL Editor, run `supabase-schema.sql` (included in this folder).
3. In Supabase Authentication settings, enable Email/password. For easiest setup, turn off email confirmation during initial testing; or keep it on and confirm both accounts.
4. Create `.env` from `.env.example` and add your project's URL and anon/public key. Do **not** use the service-role key in this frontend.
5. Run `npm install` and `npm run dev`.
6. Sign up using the two email addresses you and your fiancée will use. Add these two emails to the `allowed_emails` table using the SQL instructions at the end of the schema file. The database policies restrict checklist access to approved email addresses.
7. Deploy to Cloudflare Pages: see DEPLOY.md.

## How data is organized
- Main tasks use a section: `common`, `groom`, or `bride`.
- Subtasks are linked to their parent task and inherit its section.
- `All` is a view, not a separate list, so edits are reflected in the relevant tab.
- Changes sync through Supabase Realtime.

## Security
Only the two email addresses you explicitly add to `allowed_emails` are allowed to read/write the task list. Authenticated users outside the allow-list will not be able to access it. Keep the Supabase anon key public as intended, but never expose the service-role key.
