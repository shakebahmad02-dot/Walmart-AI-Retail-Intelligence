# Business Requirements Document (BRD)

**Project:** Walmart — AI-Powered Retail Intelligence & Demand Forecasting System

**Document Version:** 1.0

**Project Type:** Independent Retail Analytics and AI Case Study

**Project Status:** Final Documentation and Validation

---

## 1. Executive Summary

The project aims to develop an integrated retail intelligence solution that combines historical sales analytics, interactive business intelligence dashboards, machine learning-based demand forecasting, and Generative AI.

The proposed system enables business users to monitor key performance indicators, identify sales trends, evaluate regional performance, forecast customer demand, and generate actionable business recommendations.

## 2. Business Problem

Retail organizations manage large volumes of transactional and operational data. Without integrated analytical systems, transforming this data into meaningful business insights can be challenging.

Key business challenges addressed by this project include:

- Limited visibility into historical sales performance.
- Difficulty identifying regional and category-level trends.
- Inaccurate demand forecasting.
- Potential inventory overstocking and stockouts.
- Time-consuming manual data analysis and reporting.
- Difficulty translating analytical findings into business recommendations.

## 3. Business Objectives

| ID | Business Objective |
|---|---|
| BO-01 | Improve visibility into retail sales performance. |
| BO-02 | Identify high-performing stores, regions, and product categories. |
| BO-03 | Develop reliable 28-day demand forecasts. |
| BO-04 | Support data-driven inventory planning. |
| BO-05 | Centralize business reporting through interactive dashboards. |
| BO-06 | Enable natural language-based business insights using Generative AI. |
| BO-07 | Reduce forecasting error compared with a baseline model. |

## 4. Proposed Stakeholders

| Stakeholder | Business Requirement |
|---|---|
| Executive Management | Strategic performance monitoring and KPI reporting |
| Sales Managers | Sales trends and revenue analysis |
| Regional Managers | Regional and store performance comparison |
| Inventory Managers | Demand forecasting and inventory planning support |
| Supply Chain Managers | Category-level demand visibility |
| Business Analysts | Data exploration and business reporting |
| Data Analysts | Data validation, transformation, and analytical insights |
| IT Teams | System maintainability and data integration |

These stakeholders represent intended user personas for the independent case study, not actual Walmart project participants.

## 5. Project Scope

### 5.1 In Scope

- Historical retail sales analysis.
- Data cleaning, transformation, and validation.
- PostgreSQL database development.
- SQL-based business analytics.
- Excel-based business reporting.
- Power BI dashboard development.
- Regional, store, category, and department performance analysis.
- Machine learning-based demand forecasting.
- Forecasting model evaluation.
- Streamlit application development.
- Generative AI integration.
- Business recommendations and technical documentation.

### 5.2 Out of Scope

- Live Walmart database integration.
- Real-time inventory tracking.
- Automated purchase order generation.
- Production-level enterprise deployment.
- Actual profit and operating cost analysis.
- Customer-level behavioral analysis.
- Automated inventory replenishment.
- Supplier management and procurement automation.

## 6. Functional Requirements

| ID | Functional Requirement | Priority |
|---|---|---|
| FR-01 | Import and process historical retail datasets. | High |
| FR-02 | Clean and validate historical sales records. | High |
| FR-03 | Store structured data in a relational database. | High |
| FR-04 | Calculate estimated revenue and sales KPIs. | High |
| FR-05 | Analyze historical sales trends. | High |
| FR-06 | Compare regional and store performance. | High |
| FR-07 | Analyze category and department performance. | High |
| FR-08 | Generate interactive Power BI dashboards. | High |
| FR-09 | Generate 28-day demand forecasts. | High |
| FR-10 | Compare machine learning and baseline models. | High |
| FR-11 | Provide interactive application filters. | Medium |
| FR-12 | Support rule-based business questions. | Medium |
| FR-13 | Generate natural language insights using Gemini AI. | High |
| FR-14 | Handle unsupported questions without inventing information. | High |
| FR-15 | Provide business recommendations based on available data. | Medium |

## 7. Non-Functional Requirements

| ID | Requirement | Description |
|---|---|---|
| NFR-01 | Accuracy | Analytical outputs should be consistent with source data. |
| NFR-02 | Performance | Data processing should be memory-efficient. |
| NFR-03 | Usability | Dashboards should be intuitive and interactive. |
| NFR-04 | Maintainability | Code should follow a modular structure. |
| NFR-05 | Security | API credentials must be stored securely outside source code. |
| NFR-06 | Reliability | The application should handle unavailable AI services gracefully. |
| NFR-07 | Transparency | Historical results and forecasted values must be clearly distinguished. |
| NFR-08 | Reproducibility | Project setup and analytical methodology should be documented. |
| NFR-09 | Data Integrity | Data transformations should preserve analytical consistency. |
| NFR-10 | Responsible AI | AI-generated recommendations should acknowledge data limitations. |

## 8. Key Performance Indicators

| KPI | Business Purpose |
|---|---|
| Total Estimated Revenue | Measure historical sales value |
| Total Units Sold | Evaluate sales volume |
| Estimated Revenue per Unit | Evaluate average sales value per unit |
| Revenue by State | Compare regional performance |
| Revenue by Store | Identify high-performing stores |
| Revenue by Category | Measure category contribution |
| Revenue by Department | Evaluate department performance |
| Monthly Sales Trend | Identify seasonality and demand patterns |
| Forecasted Units | Support future demand planning within the case study |
| MAE | Measure average absolute forecasting error |
| RMSE | Evaluate larger forecasting errors |
| WAPE | Measure weighted percentage forecasting error |

## 9. Acceptance Criteria

| ID | Acceptance Criteria |
|---|---|
| AC-01 | Historical data is successfully cleaned and processed. |
| AC-02 | SQL queries generate consistent business metrics. |
| AC-03 | Excel reports summarize historical sales performance. |
| AC-04 | Power BI dashboards display relevant KPIs and interactive filters. |
| AC-05 | The forecasting model generates predictions for a 28-day horizon. |
| AC-06 | The selected forecasting model demonstrates lower evaluation error than the baseline. |
| AC-07 | The Streamlit application provides four functional modules. |
| AC-08 | The Generative AI assistant answers supported business questions using supplied data. |
| AC-09 | Unsupported questions are handled without intentionally fabricating information. |
| AC-10 | Sensitive API credentials are excluded from the public repository. |
| AC-11 | Project methodology and limitations are documented. |

## 10. Project Delivery Approach

The project follows an iterative, Agile-inspired development approach, with individual workstreams organized into incremental development phases.

| Phase | Workstream | Deliverable |
|---|---|---|
| 1 | Project Planning | Business objectives and project scope |
| 2 | Data Collection | Historical retail datasets |
| 3 | Data Engineering | Cleaned datasets and database structure |
| 4 | Business Analytics | SQL queries and Excel reports |
| 5 | Business Intelligence | Interactive Power BI dashboards |
| 6 | Predictive Analytics | Demand forecasting and model evaluation |
| 7 | Application Development | Streamlit retail intelligence application |
| 8 | Generative AI Integration | AI-powered business advisor |
| 9 | Quality Assurance | Functional testing and output validation |
| 10 | Project Closure | Documentation and GitHub publishing |

## 11. Risk Assessment

| Risk | Impact | Mitigation Strategy |
|---|---|---|
| Large dataset size | High | Memory optimization and aggregated reporting |
| Missing or inconsistent data | High | Data validation and preprocessing |
| Forecasting inaccuracies | High | Baseline comparison and model evaluation |
| AI-generated incorrect information | High | Data grounding, prompt constraints, and manual verification |
| API service unavailability | Medium | Exception handling and rule-based assistant |
| API credential exposure | High | Environment variables and Git exclusion |
| Historical data limitations | Medium | Transparent reporting and documented assumptions |
| Scope expansion | Medium | Defined project objectives and scope boundaries |

## 12. Expected Business Benefits

- Improved visibility into historical retail performance.
- More informed business decision-making.
- Improved demand forecasting accuracy against the selected baseline.
- Better understanding of regional and category-level performance.
- Simplified access to analytical insights.
- Support for aggregate inventory and demand planning.
- Reduced dependency on manual interpretation of analytical reports.

These benefits represent potential applications of the proposed system rather than verified improvements in Walmart's actual business operations.

## 13. Assumptions and Constraints

- Historical sales and pricing data are used for analytical purposes.
- Revenue is estimated from available selling prices and sales quantities.
- Forecasting is limited to the historical case study period.
- Actual inventory levels, supplier lead times, and profit margins are unavailable.
- Generative AI requires an internet connection and valid API credentials.
- AI-generated responses require independent verification.
- The application is a portfolio prototype rather than a production enterprise system.

## 14. Conclusion

The Walmart AI-Powered Retail Intelligence and Demand Forecasting System demonstrates how business requirements can be translated into an integrated solution using data engineering, business intelligence, predictive analytics, and Generative AI.

The project provides a practical framework for retail performance analysis, demand forecasting, and data-driven decision support within the limitations of the available historical dataset.