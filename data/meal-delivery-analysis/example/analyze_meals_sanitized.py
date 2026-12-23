"""SANITIZED EXAMPLE. This is not the production script.

Every row is randomly generated and every city is fictional.
"""
import random

import pandas as pd

CITIES = ["Sampleton", "sampleton ", "Testville", "TESTVILLE", "Demo Springs"]


def make_fake_data(rows: int = 5000, seed: int = 42) -> pd.DataFrame:
    """Build made-up deliveries with messy city names, like a real export."""
    rng = random.Random(seed)
    days = pd.date_range("2025-01-01", "2025-12-31", freq="D")
    return pd.DataFrame(
        {
            "date": [rng.choice(days) for _ in range(rows)],
            "city": [rng.choice(CITIES) for _ in range(rows)],
            "meals": [rng.randint(1, 3) for _ in range(rows)],
        }
    )


def clean(df: pd.DataFrame) -> pd.DataFrame:
    """Give each city one spelling and add a month column."""
    out = df.copy()
    out["city"] = out["city"].str.strip().str.title()
    out["month"] = out["date"].dt.to_period("M").astype(str)
    return out


def summarize(df: pd.DataFrame) -> tuple[pd.Series, pd.Series]:
    """Total meals by city and by month."""
    by_city = df.groupby("city")["meals"].sum().sort_values(ascending=False)
    by_month = df.groupby("month")["meals"].sum()
    return by_city, by_month


def main() -> None:
    raw = make_fake_data()
    by_city, by_month = summarize(clean(raw))

    # Both summaries must add up to the source, or rows were lost.
    total = raw["meals"].sum()
    if by_city.sum() != total or by_month.sum() != total:
        raise ValueError("Totals do not match the source data")

    print("SAMPLE DATA, NOT REAL FIGURES\n")
    print(by_city.to_string(), "\n")
    print(by_month.to_string(), "\n")
    print(f"Total meals: {total:,} (matches source)")


if __name__ == "__main__":
    main()
