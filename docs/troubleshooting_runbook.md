# Paid Media Warehouse Troubleshooting Runbook

## Symptom: Dashboard Spend Is Lower Than Platform UI

1. Check whether the latest platform export landed in the seed/source table.
2. Confirm `report_date` parsing in the relevant staging model.
3. Compare platform-specific campaign totals using `analyses/data_discrepancy_investigation.sql`.
4. Look for unexpected campaign IDs that are missing from `campaign_budget`.
5. If the platform changed a field name or currency unit, update the staging model and add a regression test.

## Symptom: dbt Test Fails On Duplicate Campaign-Date Rows

1. Identify the duplicated `platform`, `campaign_id`, and `report_date`.
2. Confirm whether the raw platform file contains multiple rows for ad sets or placements.
3. Decide whether the staging model should aggregate to campaign-day grain.
4. Add a note in the model description if grain changes.

## Symptom: CPA Suddenly Spikes

1. Confirm spend and conversion values from the raw source.
2. Check for missing conversion backfill from the platform.
3. Compare against the prior 7 days by campaign.
4. Communicate whether the issue is a real performance shift or a data latency issue.

