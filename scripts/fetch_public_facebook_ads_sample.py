from __future__ import annotations

import csv
from datetime import date, timedelta
from pathlib import Path
from urllib.request import urlopen


SOURCE_URL = (
    "https://huggingface.co/spaces/Fah/gradio-prediction-conversionrate/"
    "raw/main/KAG_conversion_data.csv"
)
ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "seeds" / "meta_ads_public_conversion_sample.csv"


def campaign_name(campaign_id: str) -> str:
    names = {
        "916": "Paramount Plus Trial Acquisition",
        "936": "Pluto TV Audience Expansion",
        "1178": "Showtime Bundle Conversion",
    }
    return names.get(campaign_id, f"Streaming Campaign {campaign_id}")


def main() -> None:
    with urlopen(SOURCE_URL, timeout=30) as response:
        decoded = response.read().decode("utf-8").splitlines()

    reader = csv.DictReader(decoded)
    rows = list(reader)

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    with OUTPUT.open("w", newline="", encoding="utf-8") as handle:
        fieldnames = [
            "date",
            "account_id",
            "campaign_id",
            "campaign_name",
            "adset_id",
            "objective",
            "spend_usd",
            "impressions",
            "clicks",
            "conversions",
            "video_views",
            "age",
            "gender",
            "interest",
        ]
        writer = csv.DictWriter(handle, fieldnames=fieldnames)
        writer.writeheader()

        base_date = date(2026, 4, 1)
        for index, row in enumerate(rows[:150]):
            report_date = base_date + timedelta(days=index % 30)
            xyz_campaign_id = row["xyz_campaign_id"]
            writer.writerow(
                {
                    "date": report_date.isoformat(),
                    "account_id": "public_facebook_conversion_dataset",
                    "campaign_id": f"META-PUBLIC-{xyz_campaign_id}",
                    "campaign_name": campaign_name(xyz_campaign_id),
                    "adset_id": f"FB-{row['fb_campaign_id']}",
                    "objective": "subscriptions",
                    "spend_usd": row["Spent"],
                    "impressions": row["Impressions"],
                    "clicks": row["Clicks"],
                    "conversions": row["Total_Conversion"],
                    "video_views": row["Approved_Conversion"],
                    "age": row["age"],
                    "gender": row["gender"],
                    "interest": row["interest"],
                }
            )

    print(f"Wrote normalized public Facebook ads sample to {OUTPUT}")


if __name__ == "__main__":
    main()

