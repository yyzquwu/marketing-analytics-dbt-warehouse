from __future__ import annotations

import csv
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
SEEDS = ROOT / "seeds"


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def assert_no_duplicate_campaign_days(rows: list[dict[str, object]]) -> None:
    seen: set[tuple[str, str, str]] = set()
    duplicates: list[tuple[str, str, str]] = []
    for row in rows:
        key = (str(row["platform"]), str(row["campaign_id"]), str(row["report_date"]))
        if key in seen:
            duplicates.append(key)
        seen.add(key)
    if duplicates:
        raise AssertionError(f"Duplicate campaign-day rows found: {duplicates}")


def normalize_rows() -> list[dict[str, object]]:
    unified: list[dict[str, object]] = []

    for row in read_csv(SEEDS / "meta_ads_daily.csv"):
        unified.append(
            {
                "report_date": row["date"],
                "platform": "meta",
                "campaign_id": row["campaign_id"],
                "spend_usd": float(row["spend_usd"]),
                "impressions": int(row["impressions"]),
                "clicks": int(row["clicks"]),
                "conversions": int(row["conversions"]),
            }
        )

    for row in read_csv(SEEDS / "google_ads_daily.csv"):
        unified.append(
            {
                "report_date": row["segments_date"],
                "platform": "google_ads",
                "campaign_id": row["campaign_id"],
                "spend_usd": float(row["cost_micros"]) / 1_000_000,
                "impressions": int(row["impressions"]),
                "clicks": int(row["clicks"]),
                "conversions": int(row["conversions"]),
            }
        )

    for row in read_csv(SEEDS / "tiktok_ads_daily.csv"):
        unified.append(
            {
                "report_date": row["stat_time_day"],
                "platform": "tiktok",
                "campaign_id": row["campaign_id"],
                "spend_usd": float(row["spend"]),
                "impressions": int(row["impressions"]),
                "clicks": int(row["clicks"]),
                "conversions": int(row["conversion"]),
            }
        )

    return unified


def validate_metrics(rows: list[dict[str, object]]) -> None:
    for row in rows:
        if float(row["spend_usd"]) < 0:
            raise AssertionError(f"Negative spend found: {row}")
        if int(row["clicks"]) > int(row["impressions"]):
            raise AssertionError(f"Clicks exceed impressions: {row}")
        if int(row["conversions"]) > int(row["clicks"]):
            raise AssertionError(f"Conversions exceed clicks: {row}")


def main() -> None:
    rows = normalize_rows()
    assert_no_duplicate_campaign_days(rows)
    validate_metrics(rows)
    print(f"Validated {len(rows)} unified campaign-day rows.")


if __name__ == "__main__":
    main()

