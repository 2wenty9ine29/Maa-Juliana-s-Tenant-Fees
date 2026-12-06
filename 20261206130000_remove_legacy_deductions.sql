-- BACK UP YOUR SUPABASE PROJECT BEFORE APPLYING THIS MIGRATION.
-- The rent-only app uses payments.amount as the full rent payment.
DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema = 'public' AND table_name = 'payments' AND column_name = 'net_amount'
  ) THEN
    EXECUTE 'UPDATE public.payments SET net_amount = amount';
  END IF;
END $$;

alter table public.payments drop column if exists ecg_deduction;
alter table public.payments drop column if exists ecg_updated_at;
alter table public.payments drop column if exists net_amount;
drop table if exists public.ecg_deductions cascade;
