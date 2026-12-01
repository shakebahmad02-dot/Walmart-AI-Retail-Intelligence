# Demand Forecasting — Model Evaluation Report

**Project:** Walmart — AI-Powered Retail Intelligence & Demand Forecasting System

**Version:** 1.0

**Model Type:** Time-Series Demand Forecasting

**Selected Algorithm:** LightGBM

**Forecast Horizon:** 28 Days

---

## 1. Executive Summary

The objective of the predictive analytics component is to forecast retail demand using historical Walmart M5 sales data.

Two forecasting approaches were evaluated:

- Seasonal Naive — Baseline Model
- LightGBM — Machine Learning Model

LightGBM demonstrated superior performance across all three reported evaluation metrics and was selected for generating the 28-day demand forecast.

## 2. Forecasting Objectives

- Predict retail demand over a 28-day forecast horizon.
- Identify demand patterns across stores and product categories.
- Compare machine learning performance against a traditional forecasting baseline.
- Minimize forecasting errors.
- Support aggregate inventory and demand planning.
- Integrate predictive insights into Power BI and Streamlit.

## 3. Dataset Characteristics

| Parameter | Details |
|---|---:|
| Historical Days | 1,941 |
| Historical Observations | 59,181,090 |
| Unique Products | 3,049 |
| Stores | 10 |
| States | 3 |
| Product Categories | 3 |
| Forecast Horizon | 28 Days |

The historical dataset includes sales quantities, product information, store locations, calendar attributes, and selling prices.

The forecasting output is aggregated at the store and product-category level.

## 4. Forecasting Models

### 4.1 Seasonal Naive Model

The Seasonal Naive model is a traditional time-series forecasting approach that predicts future demand using corresponding observations from previous seasonal periods.

Advantages:

- Simple implementation.
- Low computational requirements.
- Easy interpretation.
- Useful benchmark for advanced forecasting models.

Limitations:

- Limited ability to capture complex demand relationships.
- Sensitive to changing historical patterns.
- Limited adaptability to nonlinear trends.

### 4.2 LightGBM Model

LightGBM is a gradient-boosting machine learning framework that builds an ensemble of decision trees to capture complex relationships within structured datasets.

Advantages:

- Efficient model training.
- Ability to capture nonlinear relationships.
- Suitable for structured datasets.
- Support for multiple predictive features.
- Strong predictive performance on tabular data.

Limitations:

- Requires appropriate feature engineering.
- Sensitive to training and validation methodology.
- More complex than traditional forecasting methods.
- Historical relationships may not remain consistent over time.

## 5. Evaluation Metrics

### 5.1 Mean Absolute Error (MAE)

MAE measures the average absolute difference between actual and predicted demand.

Formula:

MAE = Sum of absolute prediction errors / Number of observations

Lower MAE indicates smaller average forecasting errors.

### 5.2 Root Mean Squared Error (RMSE)

RMSE measures the square root of the average squared prediction error.

Formula:

RMSE = Square root of the mean squared prediction errors

RMSE penalizes larger forecasting errors more heavily.

### 5.3 Weighted Absolute Percentage Error (WAPE)

WAPE measures total absolute forecasting error relative to total actual demand.

Formula:

WAPE = (Sum of absolute prediction errors / Sum of absolute actual values) × 100

WAPE provides an interpretable percentage-based measure of forecasting error.

## 6. Model Performance Comparison

| Evaluation Metric | Seasonal Naive | LightGBM | Better Model |
|---|---:|---:|---|
| MAE | 166.93 | 129.19 | LightGBM |
| RMSE | 308.09 | 200.94 | LightGBM |
| WAPE | 11.38% | 8.81% | LightGBM |
| Selection Status | Not Selected | Selected | LightGBM |

## 7. Relative Performance Improvement

Relative error reduction is calculated using:

Improvement (%) = ((Baseline Error − Selected Model Error) / Baseline Error) × 100

| Metric | Absolute Error Reduction | Relative Error Reduction |
|---|---:|---:|
| MAE | 37.74 | 22.61% |
| RMSE | 107.15 | 34.78% |
| WAPE | 2.57 percentage points | 22.58% |

LightGBM demonstrated an approximately 22.58% relative reduction in WAPE compared with the Seasonal Naive baseline.

The improvement represents a reduction in forecasting error, not a measured reduction in inventory costs or operational expenses.

## 8. Model Selection

LightGBM was selected based on:

- Lower Mean Absolute Error.
- Lower Root Mean Squared Error.
- Lower Weighted Absolute Percentage Error.
- Improved predictive performance relative to the baseline.
- Suitability for structured retail forecasting.

The selection is based on the reported project evaluation results and does not imply universal superiority across all forecasting datasets.

## 9. Demand Forecast Results

**Forecast Period:** May 23, 2016 – June 19, 2016

**Forecast Horizon:** 28 Days

| Product Category | Forecasted Units | Demand Contribution |
|---|---:|---:|
| FOODS | 898,002 | 68.19% |
| HOUSEHOLD | 299,806 | 22.77% |
| HOBBIES | 119,135 | 9.05% |
| Total | Approximately 1,316,942 | 100% |

Minor differences in totals and percentages arise from rounding individual forecast values.

## 10. Business Interpretation

### FOODS

FOODS represents the largest share of forecasted demand. This suggests that aggregate food-category demand should receive significant attention during inventory and distribution planning.

### HOUSEHOLD

HOUSEHOLD represents the second-largest forecasted demand contribution. Forecast information may support category-level purchasing and capacity planning.

### HOBBIES

HOBBIES represents the smallest forecasted demand contribution. Additional inventory and product-level information would be required to determine appropriate replenishment strategies.

## 11. Forecast Integration

Forecasting results are integrated into:

- Power BI demand forecasting dashboards.
- Streamlit demand forecasting module.
- Historical versus forecasted demand visualizations.
- Model performance comparison reports.
- Gemini-powered Generative AI business advisor.

This integration enables business users to interpret predictive analytics through interactive visualizations and natural language explanations.

## 12. Model Evaluation Deliverables

| File | Description |
|---|---|
| demand_forecast.csv | Generated demand forecasts |
| forecast_validation.csv | Forecast validation results |
| historical_forecast_trend.csv | Historical and predicted demand trends |
| model_performance.csv | Comparative model evaluation metrics |

## 13. Model Limitations

- The model uses historical data from 2011 to 2016.
- The forecast represents a historical case study rather than current retail demand.
- Forecasting results are aggregated at the store-category level.
- Actual inventory levels and supplier lead times are unavailable.
- Unexpected market changes may affect forecasting performance.
- Model evaluation results depend on the training and validation methodology.
- Lower forecasting error does not guarantee measurable operational savings.
- Production-level forecasting performance has not been established.

## 14. Future Improvements

- Rolling-window time-series cross-validation.
- Additional forecasting model comparisons.
- Hyperparameter optimization.
- SKU-level demand forecasting.
- Prediction intervals and uncertainty estimation.
- Automated model monitoring.
- Automated model retraining.
- Integration with actual inventory and supplier data.

## 15. Conclusion

LightGBM demonstrated stronger reported forecasting performance than the Seasonal Naive baseline across MAE, RMSE, and WAPE.

The selected model achieved a WAPE of 8.81%, representing an approximately 22.58% relative reduction in forecasting error compared with the baseline.

The forecasting component demonstrates the practical application of machine learning to retail demand planning and its integration with business intelligence and Generative AI systems.