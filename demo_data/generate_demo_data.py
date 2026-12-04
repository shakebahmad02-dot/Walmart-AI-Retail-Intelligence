from pathlib import Path
import numpy as np
import pandas as pd

BASE_DIR = Path(__file__).resolve().parent
rng = np.random.default_rng(42)

# Synthetic store configuration
stores = {
    "CA": 4,
    "TX": 3,
    "WI": 3
}

categories = {
    "FOODS": 3,
    "HOUSEHOLD": 2,
    "HOBBIES": 2
}

store_rows = []

for state, count in stores.items():
    for i in range(1, count + 1):
        store_rows.append({
            "store_id": f"{state}_{i}",
            "state_id": state
        })

store_df = pd.DataFrame(store_rows)

# Generate synthetic historical daily sales
dates = pd.date_range("2011-01-29", "2016-05-22")
rows = []

for date in dates:
    for store in store_rows:
        for category, count in categories.items():
            for i in range(1, count + 1):

                base = {
                    "FOODS": 300,
                    "HOUSEHOLD": 150,
                    "HOBBIES": 90
                }[category]

                seasonality = 1 + 0.15 * np.sin(
                    2 * np.pi * date.dayofyear / 365.25
                )

                growth = 1 + 0.04 * (date.year - 2011)

                units = int(rng.poisson(
                    base * seasonality * growth
                ))

                price = {
                    "FOODS": 3.0,
                    "HOUSEHOLD": 5.0,
                    "HOBBIES": 4.0
                }[category]

                rows.append({
                    "date": date,
                    "store_id": store["store_id"],
                    "state_id": store["state_id"],
                    "category": category,
                    "department": f"{category}_{i}",
                    "total_units_sold": units,
                    "estimated_revenue": round(
                        units * price, 2
                    )
                })

daily = pd.DataFrame(rows)

# Monthly sales report
daily["year"] = daily["date"].dt.year
daily["month"] = daily["date"].dt.month
daily["month_name"] = daily["date"].dt.month_name()
daily["quarter"] = daily["date"].dt.quarter
daily["year_month"] = daily["date"].dt.strftime("%Y-%m")

monthly = daily.groupby([
    "year", "month", "month_name", "quarter",
    "year_month", "state_id", "store_id",
    "category", "department"
], as_index=False)[[
    "total_units_sold", "estimated_revenue"
]].sum()

# Historical demand
historical = daily.groupby([
    "date", "store_id", "state_id", "category"
], as_index=False)["total_units_sold"].sum()

historical = historical.rename(
    columns={"total_units_sold": "actual_units"}
)

# Illustrative 28-day forecast
forecast_rows = []

recent = historical[
    historical["date"] >= "2016-04-25"
]

averages = recent.groupby([
    "store_id", "state_id", "category"
])["actual_units"].mean()

for date in pd.date_range("2016-05-23", periods=28):
    for (store, state, category), average in averages.items():

        forecast_rows.append({
            "date": date,
            "store_id": store,
            "state_id": state,
            "category": category,
            "forecasted_units": max(
                0, round(average * rng.uniform(0.95, 1.05))
            ),
            "model_name": "Synthetic Demo"
        })

forecast = pd.DataFrame(forecast_rows)

# Historical and forecast trend
historical["forecasted_units"] = np.nan
historical["data_type"] = "Historical"

future = forecast.drop(columns=["model_name"]).copy()
future["actual_units"] = np.nan
future["data_type"] = "Forecast"

trend = pd.concat([
    historical, future
], ignore_index=True)

trend = trend[[
    "date", "store_id", "state_id", "category",
    "actual_units", "forecasted_units", "data_type"
]]

# Model performance schema
# No fabricated model evaluation scores
performance = pd.DataFrame([{
    "model_name": "Synthetic Demo",
    "MAE": np.nan,
    "RMSE": np.nan,
    "WAPE (%)": np.nan,
    "selected_model": True,
    "forecast_horizon": 28
}])

# Save separate demo files
files = {
    "excel/exports/monthly_sales_report.csv": monthly,
    "powerbi/demand_forecast.csv": forecast,
    "powerbi/historical_forecast_trend.csv": trend,
    "powerbi/model_performance.csv": performance,
    "data/processed/dim_store.csv": store_df
}

for relative_path, dataframe in files.items():

    output = BASE_DIR / relative_path
    output.parent.mkdir(parents=True, exist_ok=True)

    dataframe.to_csv(output, index=False)

    print(
        f"Created: {relative_path} "
        f"| Rows: {len(dataframe):,}"
    )

print("\nSynthetic demo data generated successfully.")
print("Original project data remains unchanged.")
