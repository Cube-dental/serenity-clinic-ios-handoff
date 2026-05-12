-- Drop UNIQUE(patient_id, date) on opd_cards so an aesthetic-clinic
-- patient can have multiple OPD entries in one day (e.g. morning
-- consultation + afternoon procedure, or split-session multi-doctor).
--
-- The original constraint (created with the initial schema, no
-- migration file in this repo) was a Cube-Dental holdover where
-- "one visit = one OPD per day" was the rule. Serenity Aesthetic
-- doesn't share that invariant — same patient, same day, two
-- distinct treatment sessions is a normal flow.
--
-- After this migration, idempotency lives in the iOS save-start
-- `editingId` lock (one logical card per save attempt) + the
-- per-row primary key. Duplicate (patient, date) rows are now
-- allowed but the iOS UI nudges the user toward "open existing"
-- when they hit the same key.
--
-- Verified on prod 2026-05-12 via probe:
--   curl ".../rest/v1/opd_cards?date=eq.2026-05-12"
--   → 2 rows already, both distinct patient_ids; trying to add a
--     second row for the same patient_id today tripped
--     `opd_cards_patient_date_unique`.

ALTER TABLE public.opd_cards
  DROP CONSTRAINT IF EXISTS opd_cards_patient_date_unique;

-- HN unique stays — that's the running counter and should remain
-- globally unique across the clinic. The iOS save path's
-- server-aware HN generator + retry-with-server-max already
-- handles cross-device races on this constraint.
