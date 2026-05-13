# Serenity Clinic — Mac↔PC Handoff (`serenity-clinic-app-project`)

Cross-machine handoff repo สำหรับ Serenity Clinic project — เปลี่ยนชื่อจาก
`serenity-clinic-ios-handoff` (2026-05-13) ให้ตรงกับชื่อ local folder
`serenity clinic app project`. URL เก่า 301-redirect มาที่นี่อัตโนมัติ.

ใช้สำหรับโยนไฟล์ที่ Mac (iOS dev) ทำเสร็จไปให้ PC ที่คลินิก (web dev) consume —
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
                                                 cd C:\Users\Yuthapong\claude serenity clinic\serenity-clinic-app-project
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

## Migration index

| File | Applied prod | Notes |
|------|--------------|-------|
| `20260512180000_opd_cards_allow_multi_visit.sql` | ✅ 2026-05-12 | Drop `opd_cards_patient_date_unique` — supports multi-visit/day for aesthetic clinic. Verified via duplicate INSERT probe returning HTTP 201. |

## URLs

- Repo: https://github.com/Cube-dental/serenity-clinic-app-project
- Raw file pattern: `https://raw.githubusercontent.com/Cube-dental/serenity-clinic-app-project/main/<path>`
- Old name (`serenity-clinic-ios-handoff`) still redirects 301 → here

## Notes

- **No secrets** in this repo — service-role keys, JWT tokens, etc.
  stay out. Migrations are public-safe (DDL + DML on public tables).
- **No `.env`** — keep on machine.
- **Naming convention**: `YYYYMMDDHHMMSS_short_description.sql` matches
  the convention in the actual web repo.
