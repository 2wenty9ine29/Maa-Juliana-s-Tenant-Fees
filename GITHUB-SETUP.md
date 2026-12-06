# GitHub replacement steps

1. Download and unzip the release archive.
2. In your GitHub repository, replace the existing files and folders with the contents of this archive. Keep `.github/`, `supabase/`, and `app/` at the repository root.
3. Commit the replacement files to your default branch.
4. In GitHub, open **Actions** and confirm the Pages deployment workflow completes successfully.
5. Open the deployed site and refresh it. The service-worker cache version has been changed so the browser fetches the new rent-only app.
6. Keep `mad-juliana-tenants-backup-ecg-cleared.json` as the clean tenant/payment data backup. The app itself seeds these records on a fresh install; existing browser data is migrated on startup.

## Supabase cleanup
The app no longer uses the retired deduction feature. The SQL migration in `supabase/migrations/20261206130000_remove_legacy_deductions.sql` clears legacy values and drops the retired database fields/table. It is destructive to historical deduction data. Back up the Supabase project first, review the SQL, and only then apply it in the Supabase SQL Editor. GitHub Pages deployment does not automatically run SQL migrations.
