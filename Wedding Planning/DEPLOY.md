# Deploy to Cloudflare Pages (free)

1. Go to https://dash.cloudflare.com > Workers & Pages > Create > Pages > Connect to Git.
2. Pick the GitHub repo that contains this folder.
3. Build settings:
   - Framework preset: Vite (or None)
   - Build command: `npm run build`
   - Build output directory: `dist`
   - Root directory (advanced): `Wedding Planning`
4. Environment variables (Production):
   - `VITE_SUPABASE_URL` = your Supabase project URL
   - `VITE_SUPABASE_ANON_KEY` = your Supabase anon/public key (never the service-role key)
   - `NODE_VERSION` = `20`
5. Save and Deploy. Every push to GitHub redeploys automatically.
6. In Supabase > Authentication > URL Configuration, add your new `*.pages.dev` address as the Site URL.
