# Business Insights and Strategic Recommendations

**Project:** Walmart — AI-Powered Retail Intelligence & Demand Forecasting System

**Version:** 1.0

**Analysis Period:** January 2011 – May 2016

---

## 1. Executive Summary

This report presents key business findings derived from historical retail sales analysis, regional performance evaluation, category-level analysis, and machine learning-based demand forecasting.

The analysis combines SQL, Python, Excel, Power BI, predictive analytics, and Generative AI to support data-driven retail decision-making.

## 2. Executive KPI Summary

| Key Performance Indicator | Result |
|---|---:|
| Total Estimated Revenue | $191.58 Million |
| Total Units Sold | 66.93 Million |
| Estimated Revenue per Unit | $2.86 |
| Total Stores | 10 |
| Total Products | 3,049 |
| Total States | 3 |
| Total Categories | 3 |
| Total Departments | 7 |
| Forecasted Demand | 1.32 Million Units |
| Selected Forecasting Model | LightGBM |
| Forecasting WAPE | 8.81% |

## 3. Regional Performance Analysis

| State | Estimated Revenue | Revenue Contribution |
|---|---:|---:|
| California | $85.97 Million | 44.9% |
| Texas | $55.12 Million | 28.8% |
| Wisconsin | $50.49 Million | 26.4% |

### Key Insights

- California generates the highest estimated revenue.
- Texas represents the second-largest regional revenue contribution.
- Wisconsin contributes approximately one-quarter of total estimated revenue.
- Store CA_3 generates approximately $32.70 million in estimated revenue, making it the highest-revenue store in the dataset.

### Business Recommendations

- Prioritize detailed demand and capacity analysis in high-revenue regions.
- Investigate differences in store-level performance.
- Evaluate regional product preferences before allocating inventory.
- Consider store count and operating conditions before comparing regional efficiency.

## 4. Product Category Analysis

| Category | Estimated Revenue | Revenue Contribution |
|---|---:|---:|
| FOODS | $111.14 Million | 58.0% |
| HOUSEHOLD | $57.12 Million | 29.8% |
| HOBBIES | $23.32 Million | 12.2% |

### Key Insights

- FOODS is the largest revenue-generating category.
- HOUSEHOLD represents approximately 30% of estimated revenue.
- HOBBIES contributes the smallest share of historical revenue.
- Revenue concentration in FOODS highlights its importance within the analyzed retail portfolio.

### Business Recommendations

- Prioritize demand monitoring for the FOODS category.
- Evaluate category-level seasonal demand patterns.
- Investigate department-level performance to identify growth opportunities.
- Assess profitability and inventory turnover before making category investment decisions.

## 5. Historical Sales Trend Analysis

| Year | Estimated Revenue |
|---|---:|
| 2011 | $23.89 Million |
| 2012 | $32.65 Million |
| 2013 | $35.92 Million |
| 2014 | $37.86 Million |
| 2015 | $42.42 Million |
| 2016 | $18.84 Million |

### Key Insights

- Estimated annual revenue increased consistently between 2012 and 2015.
- The year 2015 recorded the highest estimated revenue among complete calendar years.
- Estimated revenue increased by approximately 29.9% between 2012 and 2015.
- The years 2011 and 2016 contain partial-year observations and should not be directly compared with complete calendar years.

### Business Recommendations

- Monitor year-over-year performance using comparable reporting periods.
- Analyze monthly sales patterns to identify seasonal demand fluctuations.
- Evaluate the relationship between pricing, calendar events, and sales performance.
- Incorporate historical demand patterns into future forecasting models.

## 6. Predictive Demand Analysis

The selected LightGBM model generates a 28-day demand forecast covering May 23, 2016, through June 19, 2016.

| Category | Forecasted Units | Demand Contribution |
|---|---:|---:|
| FOODS | 898,002 | 68.19% |
| HOUSEHOLD | 299,806 | 22.77% |
| HOBBIES | 119,135 | 9.05% |
| Total | Approximately 1,316,942 | 100% |

Individual values and percentages are rounded.

### Key Insights

- FOODS represents more than two-thirds of forecasted demand.
- HOUSEHOLD represents approximately 23% of forecasted demand.
- HOBBIES represents approximately 9% of forecasted demand.
- FOODS has a higher share of forecasted unit demand than its share of historical estimated revenue. These measures represent different quantities and should not be interpreted as direct evidence of category growth.

### Business Recommendations

- Use forecasted category demand to support aggregate purchasing and distribution planning.
- Prioritize capacity assessments for high-volume categories.
- Incorporate actual stock availability, product shelf life, and supplier lead times before determining replenishment quantities.
- Monitor forecast deviations when actual sales become available.

## 7. Forecasting Model Performance

| Metric | Seasonal Naive | LightGBM |
|---|---:|---:|
| MAE | 166.93 | 129.19 |
| RMSE | 308.09 | 200.94 |
| WAPE | 11.38% | 8.81% |

### Key Insights

- LightGBM achieved lower forecasting errors across all reported evaluation metrics.
- WAPE decreased by 2.57 percentage points.
- Relative WAPE reduction was approximately 22.58%.
- Lower RMSE indicates improved performance against larger forecasting errors in the reported evaluation.

### Business Recommendations

- Use LightGBM as the preferred forecasting model within the case study.
- Retain Seasonal Naive as a benchmark for future model evaluations.
- Conduct rolling-window validation before considering production deployment.
- Monitor forecasting accuracy across individual stores and categories.

## 8. Generative AI Business Intelligence

The Gemini-powered business advisor provides natural language access to aggregated analytical results.

### Supported Business Questions

- Which product category generates the highest estimated revenue?
- Which state and store demonstrate the highest revenue?
- How does LightGBM perform compared with the baseline?
- What demand planning recommendations can be derived from the forecast?
- What information is unavailable within the dataset?

### Initial Functional Testing

| Test Scenario | Observed Result |
|---|---|
| Category revenue analysis | Passed |
| Forecasting model comparison | Passed |
| Regional and store analysis | Passed |
| Demand planning recommendations | Passed with limitations |
| Unsupported financial information | Passed |

An initial test identified an incorrect revenue magnitude in an AI-generated response. Additional prompt constraints were introduced, and the subsequent test returned the expected revenue magnitude.

These tests demonstrate initial functionality but do not guarantee the accuracy of all future AI-generated responses.

## 9. Strategic Recommendations

| Priority | Recommendation | Intended Business Value |
|---|---|---|
| High | Prioritize FOODS demand monitoring | Support high-volume category planning |
| High | Adopt LightGBM within the forecasting prototype | Reduce forecasting error against the baseline |
| High | Integrate actual inventory and supplier data | Enable more informed replenishment decisions |
| Medium | Analyze regional and store performance | Support resource allocation decisions |
| Medium | Monitor seasonal sales patterns | Improve demand planning |
| Medium | Develop automated reporting pipelines | Potentially reduce manual reporting effort |
| Medium | Validate AI-generated numerical insights | Improve analytical reliability |
| Low | Explore cloud deployment | Improve accessibility and scalability |

## 10. Potential Business Impact

The proposed system demonstrates potential applications in:

- Retail performance monitoring.
- Data-driven strategic planning.
- Demand forecasting.
- Aggregate inventory planning.
- Regional performance evaluation.
- Category-level decision-making.
- Automated analytical insight generation.

The measured project achievement is the reduction in forecasting error against the selected baseline.

Financial savings, inventory cost reductions, stockout reductions, and operational efficiency improvements have not been measured.

## 11. Limitations

- Historical data does not represent current Walmart operations.
- Estimated revenue is not equivalent to audited corporate revenue.
- Profit margins and operating costs are unavailable.
- Actual inventory levels and supplier lead times are unavailable.
- Forecasts are aggregated at the store-category level.
- Revenue comparisons do not independently establish profitability or operational efficiency.
- Generative AI outputs require verification.
- The proposed recommendations have not been implemented or evaluated in actual Walmart operations.

## 12. Conclusion

The Walmart AI-Powered Retail Intelligence and Demand Forecasting System demonstrates how historical retail data can be transformed into actionable analytical insights through business intelligence, machine learning, and Generative AI.

The analysis identifies FOODS as the largest revenue-generating category, California as the highest-revenue state, and LightGBM as the better-performing forecasting model in the reported evaluation.

The project provides a practical framework for data-driven retail decision support while maintaining transparency regarding data limitations and unverified business outcomes.

---

**Disclaimer:** This report is part of an independent professional portfolio project using the publicly available Walmart M5 Forecasting dataset. It is not an official Walmart business report.