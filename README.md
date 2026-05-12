# Serenity Clinic iOS — Mac↔PC Handoff

Cross-machine handoff repo สำหรับ Serenity Clinic project. ใช้สำหรับโยน
ไฟล์ที่ Mac (iOS dev) ทำเสร็จไปให้ PC ที่คลินิก (web dev) consume —
หรือกลับทาง.

## Why this repo exists

Mac and PC don't share access to `zoromon-tony/serenity-clinic-emr`
(private). This repo (under `Cube-dental` account) is the neutral
ground both sides can read + write to.

Typical flow:

```
Mac (iOS Claude)                             PC (web Claude)
─────────────────                            ─────────────────
1. iOS catches a bug needing a               
   migration → Claude writes SQL                                
                                            
2. Claude pushes here                  ───►  3. PC pulls
                                                 cd C:\Users\Yuthapong\claude serenity clinic\serenity-clinic-ios-handoff
                                                 git pull
                                            
                                             4. PC copies the migration into the
                                                actual web repo
                                                cp supabase/migrations/* \
                                                   ../serenity-clinic-emr/supabase/migrations/
                                            
                                             5. PC commits + applies via Supabase CLI
                                                cd ../serenity-clinic-emr
                                                git add ... && git commit ... && git push
                                                supabase db push  (or paste on dashboard)
```

## Layout

| Path | Purpose |
|------|---------|
| `supabase/migrations/` | SQL migration files for the Serenity Supabase project (`gtdgsasiufjgtcrnruiy`) |

## Notes

- **No secrets** in this repo — service-role keys, JWT tokens, etc.
  stay out. Migrations are public-safe (DDL + DML on public tables).
- **No `.env`** — keep on machine.
- **Naming convention**: `YYYYMMDDHHMMSS_short_description.sql` matches
  the convention in the actual web repo.
