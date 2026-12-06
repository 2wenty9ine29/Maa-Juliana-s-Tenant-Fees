# Mad Juliana’s Tenants Payment

A local-first tenant payment tracker for one property/group.

## Features
- Tenant profiles and monthly rent rates
- Payment recording with 6-month, 1-year, 2-year, and custom amount options
- Calendar-aware coverage calculation in months and days
- Payment history and generated tenancy-agreement image receipts
- Reminders and payment end-date overview
- Undo after supported changes
- Full JSON backup export
- Optional Supabase cloud sync
- Copy/paste tenant price updates
- Durable local storage using localStorage and IndexedDB

## Current version: 2.3.6.0

This version is rent-only. The previous utility-bill deduction workflow, screens, receipt rows, payment calculations, and cloud synchronization paths have been removed. Existing payment amounts are treated as rent payments in full.

## Fresh install data
The app starts with the cleaned tenant and payment records from `mad-juliana-tenants-backup-ecg-cleared.json` (included in the release ZIP). Existing browser data is migrated on startup: legacy deduction fields are stripped, and any payment previously reduced by a deduction is recalculated from its original recorded payment amount.

## GitHub Pages deployment
The site is served from the `app/` directory. Keep the repository structure intact and publish the `app/` directory using the GitHub Actions workflow in `.github/workflows/pages.yml`.

## Supabase
Cloud sync continues to use the existing tenant and payment tables. This app no longer reads or writes utility-deduction records. The optional SQL cleanup migration in `supabase/migrations/` removes the retired columns/table after backing up the database. Review it before applying it to a production Supabase project.
