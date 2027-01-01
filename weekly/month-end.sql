-- Run with SQLite 3 in a fresh session. All timestamps are UTC.
-- These are three examples, not the full December dataset.
-- https://status.emnify.com/incidents/3crbbqsj91zg
-- https://status.retool.com/incidents/rxc3hxqh782c
-- https://status.twilio.com/incidents/f5jm7zs90s6j
CREATE TEMP TABLE records (vendor TEXT, started_at TEXT, resolved_at TEXT);
INSERT INTO records VALUES
  ('emnify','2026-12-31T20:13:43.449Z','2027-01-01T11:21:07.726Z'),
  ('Retool','2026-12-31T16:48:00.098Z','2027-01-01T16:53:51.195Z'),
  ('Twilio','2026-12-31T06:36:13.502Z','2027-01-01T20:54:23.594Z');

-- A resolution at the cutoff counts as resolved. Dates use one fixed format.
-- This reconstructs event time. Save snapshots to preserve what was known.
WITH cutoffs(at_utc) AS (VALUES
  ('2027-01-01T05:05:00.000Z'),
  ('2027-01-01T12:00:00.000Z'),
  ('2027-01-01T17:00:00.000Z'),
  ('2027-01-01T23:25:00.000Z')
)
SELECT at_utc, COUNT(*) AS december_starts,
       SUM(CASE WHEN resolved_at IS NULL OR resolved_at > at_utc
                THEN 1 ELSE 0 END) AS unresolved_at_cutoff
FROM records CROSS JOIN cutoffs
WHERE started_at >= '2026-12-01T00:00:00.000Z'
  AND started_at <  '2027-01-01T00:00:00.000Z'
GROUP BY at_utc ORDER BY at_utc;
-- Expected unresolved counts for these three records: 3, 2, 1, 0.
