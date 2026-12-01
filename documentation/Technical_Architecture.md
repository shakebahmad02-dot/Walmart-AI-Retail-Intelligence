# Technical Architecture Document

**Project:** Walmart — AI-Powered Retail Intelligence & Demand Forecasting System

**Version:** 1.0

**Architecture Type:** Modular Analytics and AI Decision-Support System

---

## 1. Architecture Overview

The system follows a modular, layered architecture that integrates data processing, relational database management, business intelligence, predictive analytics, and Generative AI.

Each layer performs a specific function within the end-to-end retail analytics workflow.

## 2. System Architecture

```mermaid
flowchart TD
    A[Walmart M5 Dataset] --> B[Python Data Processing]
    B --> C[Processed Retail Data]
    C --> D[PostgreSQL Database]
    D --> E[SQL Business Analytics]
    E --> F[Excel Reports]
    C --> G[Power BI Data Model]
    C --> H[Machine Learning Pipeline]
    H --> I[Seasonal Naive Baseline]
    H --> J[LightGBM Model]
    I --> K[Model Evaluation]
    J --> K
    K --> L[28-Day Demand Forecast]
    L --> G
    F --> M[Streamlit Application]
    L --> M
    K --> M
    M --> N[Rule-Based Assistant]
    M --> O[Business Data Context]
    O --> P[Google Gemini API]
    P --> Q[AI Business Insights]
```

## 3. Architecture Layers

| Layer | Technology | Responsibility |
|---|---|---|
| Data Source | Kaggle M5 Dataset | Historical sales, calendar, and pricing data |
| Data Processing | Python, Pandas, NumPy | Data cleaning, transformation, and validation |
| Database | PostgreSQL | Structured relational data storage |
| Analytics | SQL | Business queries and KPI calculations |
| Reporting | Microsoft Excel | Aggregated business reports |
| Business Intelligence | Power BI, DAX, Power Query | Interactive dashboards and visualization |
| Predictive Analytics | LightGBM, Scikit-learn | Demand forecasting and model evaluation |
| Application | Streamlit, Plotly | Interactive retail intelligence interface |
| Generative AI | Google Gemini API | Natural language insights and recommendations |
| Version Control | Git and GitHub | Source code management and documentation |

## 4. Data Source Layer

The project uses three primary files from the Walmart M5 Forecasting Accuracy dataset:

| File | Purpose |
|---|---|
| calendar.csv | Dates, calendar attributes, events, and SNAP indicators |
| sales_train_evaluation.csv | Historical product-store sales quantities |
| sell_prices.csv | Weekly product selling prices |

The historical dataset contains 3,049 unique products across 10 stores in California, Texas, and Wisconsin.

The sales data covers 1,941 historical days, representing 59,181,090 product-store-day observations, including zero-sales observations.

## 5. Data Processing Layer

Python is used to prepare the historical retail data for analytical consumption.

Key processing activities include:

- Dataset exploration and schema validation.
- Missing value identification.
- Data type optimization.
- Transformation of historical sales data.
- Integration of sales, calendar, and pricing information.
- Estimated revenue calculation.
- Data aggregation.
- Export of processed datasets.

The processing layer separates raw data from transformed analytical data to improve maintainability and reproducibility.

## 6. Database and Data Modeling

PostgreSQL provides the relational database environment for structured retail analytics.

The analytical data model includes the following logical tables:

| Table | Type | Purpose |
|---|---|---|
| dim_date | Dimension | Calendar and date attributes |
| dim_product | Dimension | Product, category, and department attributes |
| dim_store | Dimension | Store and state information |
| fact_sales | Fact | Historical sales quantities |
| fact_prices | Fact | Product selling prices |

A dimensional modeling approach separates measurable business transactions from descriptive attributes.

SQL queries support:

- Revenue and sales volume analysis.
- Regional and store performance.
- Category and department analysis.
- Monthly and annual sales trends.
- Business KPI reporting.

## 7. Business Intelligence Layer

Power BI provides an interactive visualization environment for historical sales and predictive analytics.

### Dashboard Pages

1. Executive Overview
2. Sales & Trend Analysis
3. Regional Performance
4. Category & Department Analysis
5. AI Demand Forecasting

### Analytical Capabilities

- Interactive filtering.
- KPI cards.
- Time-series analysis.
- Regional performance comparison.
- Category and department contribution analysis.
- Historical versus forecasted demand visualization.
- Forecasting model performance comparison.

DAX measures and dimensional modeling support business KPI calculations and interactive analysis.

## 8. Machine Learning Architecture

The predictive analytics layer generates a 28-day demand forecast and evaluates model performance against a baseline.

### Forecasting Workflow

```mermaid
flowchart TD
    A[Historical Sales Data] --> B[Data Preparation]
    B --> C[Time-Series Feature Engineering]
    C --> D[Training and Validation]
    D --> E[Seasonal Naive]
    D --> F[LightGBM]
    E --> G[Error Metric Comparison]
    F --> G
    G --> H[Selected LightGBM Model]
    H --> I[28-Day Demand Forecast]
    I --> J[Power BI and Streamlit]
```

### Model Evaluation

| Metric | Seasonal Naive | LightGBM |
|---|---:|---:|
| MAE | 166.93 | 129.19 |
| RMSE | 308.09 | 200.94 |
| WAPE | 11.38% | 8.81% |

LightGBM was selected because it achieved lower errors across all three reported evaluation metrics.

The model demonstrated an approximately 22.58% relative reduction in WAPE compared with the Seasonal Naive baseline.

### Forecast Output

- Forecast horizon: 28 days.
- Forecast period: May 23, 2016 – June 19, 2016.
- Forecasted demand: Approximately 1.32 million units.
- Forecast granularity: Aggregated store and product-category level.

## 9. Streamlit Application Architecture

The Streamlit application provides a centralized interface for interacting with historical analytics, predictive forecasts, and AI-generated insights.

| Module | Function |
|---|---|
| Executive Overview | Business KPIs and performance summaries |
| Sales Intelligence | Historical sales and revenue analysis |
| Demand Forecasting | Predicted demand and model evaluation |
| AI Assistant | Rule-based analytics and Generative AI insights |

The application uses processed analytical CSV files and Plotly visualizations to provide interactive business intelligence.

## 10. Generative AI Architecture

The Generative AI module integrates Google Gemini with structured business data.

### AI Processing Workflow

```mermaid
flowchart TD
    A[User Business Question] --> B[Streamlit Interface]
    C[Historical Sales Report] --> F[Business Data Context]
    D[Demand Forecast] --> F
    E[Model Performance Report] --> F
    B --> G[Prompt Construction]
    F --> G
    G --> H[Google Gemini API]
    H --> I[AI-Generated Business Analysis]
    I --> J[Streamlit Response]
```

### AI Implementation

| Component | Technology |
|---|---|
| AI Provider | Google Gemini |
| Model | gemini-3.5-flash-lite |
| SDK | google-genai |
| Credential Management | python-dotenv |
| Application Interface | Streamlit |
| Data Grounding | Dynamically calculated business metrics |
| Prompt Design | Context-based instructions and numerical constraints |

### AI Capabilities

- Historical revenue and sales interpretation.
- Regional and category performance analysis.
- Forecasting model comparison.
- Demand forecast interpretation.
- Illustrative inventory planning recommendations.
- Handling questions outside the available dataset.

The system uses context-grounded prompting. It does not fine-tune the Gemini model or provide unrestricted access to the PostgreSQL database.

## 11. Application Data Interfaces

| File | Application Purpose |
|---|---|
| monthly_sales_report.csv | Historical business metrics |
| demand_forecast.csv | Predicted demand |
| historical_forecast_trend.csv | Historical and forecast visualization |
| model_performance.csv | Forecasting model evaluation |
| forecast_validation.csv | Forecast validation analysis |

## 12. Security and Responsible AI

The system incorporates the following security and responsible AI practices:

- API credentials stored using environment variables.
- Separation of sensitive credentials from source code.
- Exclusion of secret files from public version control.
- Prompt instructions against fabricated numerical claims.
- Explicit differentiation between historical and forecasted data.
- Exception handling for AI service unavailability.
- Rule-based analytics as an alternative to Generative AI.
- Manual verification of AI-generated numerical outputs.

Only the user question and constructed business data context are submitted to the external Generative AI service.

## 13. Project Directory Structure

```text
Walmart-AI-Retail-Intelligence/
├── ai_assistant/
│   ├── app.py
│   ├── genai_engine.py
│   └── test_gemini.py
├── data/
├── documentation/
├── excel/
├── models/
├── notebooks/
├── powerbi/
├── screenshots/
├── sql/
├── .env.example
├── .gitignore
├── README.md
└── requirements.txt
```

The local .env file contains sensitive credentials and must not be included in the public repository.

## 14. Architecture Limitations

- The system operates on historical data rather than live retail transactions.
- Data processing and reporting are primarily batch-based.
- The Streamlit application consumes exported analytical files rather than executing live database queries.
- Demand forecasts are aggregated and do not directly support SKU-level replenishment.
- Generative AI requires an internet connection and valid API credentials.
- AI-generated responses may contain inaccuracies.
- Production deployment, enterprise authentication, and automated data pipelines are outside the current project scope.

## 15. Future Enhancements

- Automated ETL pipelines.
- Direct PostgreSQL integration with Streamlit.
- SKU-level demand forecasting.
- Inventory optimization using stock and supplier lead-time data.
- Automated numerical validation of AI responses.
- Cloud deployment.
- Role-based access control.
- Model monitoring and automated retraining.

## 16. Conclusion

The technical architecture demonstrates the integration of data engineering, SQL analytics, business intelligence, machine learning, and Generative AI within a unified retail intelligence prototype.

The modular design supports maintainability, analytical transparency, and future system enhancements.