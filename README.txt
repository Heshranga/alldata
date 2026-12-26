MY FINANCE — VERSION 1.1 (SUPABASE CLOUD + MOBILE)
==================================================

WHAT'S INCLUDED
- Email/password login using your existing Supabase project.
- Cloud database storage in public.my_finance_data.
- Row Level Security: each signed-in user can access only their own record.
- Mobile responsive interface for phone, tablet and desktop.
- My Money, Sister's Money and Other Money wallets.
- Bank and cash account balances, daily activity, expenses, bills, events,
  reimbursements, monthly reports, JSON backup and CSV export.

FIRST-TIME SUPABASE SETUP
1. Open https://supabase.com/dashboard and select project:
   wuykhjnlyleedpkcupvy
2. Open SQL Editor > New query.
3. Open supabase-setup.sql from this folder, copy the entire contents,
   paste into SQL Editor and click Run.
4. Open Authentication > Providers > Email and make sure Email is enabled.
5. Open Authentication > URL Configuration and add the deployed app URL
   to Site URL / Redirect URLs when you host it.
6. Deploy this folder to an HTTPS static host (for example Netlify, Vercel,
   or your own web hosting). Do not use file:// to test Supabase auth.
7. Open the HTTPS website. Sign in using the email and password of the
   existing Supabase Auth user. Do not create a second account unless needed.

IMPORTANT LOGIN NOTES
- The app does not know or store your old password. Use your existing
  Supabase Auth email and password on the login screen.
- If the project has email confirmation enabled, a new account must confirm
  its email before signing in. Existing accounts should use Sign in.
- Never share your password, OTP, recovery codes or service_role key.
- The Supabase anon/publishable key is intended for browser use; database
  security depends on the RLS policies in supabase-setup.sql.
- Never put a Supabase service_role key in this frontend.

DATA SYNC
- After login, the app loads the signed-in user's cloud record.
- Each change is saved to Supabase shortly after it is entered.
- A small status in the sidebar shows cloud save status.
- If a local browser backup exists but the cloud row is empty, the app asks
  whether to import that local data into the signed-in account.
- Download JSON backups periodically from the app.

MOBILE USE
- The layout adapts to mobile screens.
- Use the menu button to open navigation.
- Add income, expenses, payments and daily activities from the mobile UI.

FILES
- index.html            Main application page
- styles.css            Responsive premium interface
- app.js                Application logic and Supabase Auth / database sync
- supabase-setup.sql    Required database table and RLS policies

NOTE
The app uses one JSONB row per authenticated user for this first cloud version.
This is a simple private storage design suitable for an individual workspace.
For larger multi-user/family collaboration, a normalized relational schema
and additional policies should be introduced before sharing access.
