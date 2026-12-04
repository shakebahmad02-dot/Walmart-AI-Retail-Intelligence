<!-- PROJECT BANNER -->

<p align="center">
  <img src="screenshots/project_banner.png" width="100%" alt="AI-Powered Retail Intelligence"/>
</p>

<h1 align="center">
  Walmart — AI-Powered Retail Intelligence & Demand Forecasting System
</h1>

<p align="center">
  <strong>Data Engineering • Business Intelligence • Predictive Analytics • Generative AI</strong>
</p>

<p align="center">
  An end-to-end retail intelligence platform transforming historical sales data into interactive business insights, demand forecasts, and AI-powered recommendations.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white"/>
  <img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white"/>
  <img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white"/>
  <img src="https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
  <img src="https://img.shields.io/badge/Excel-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white"/>
  <img src="https://img.shields.io/badge/Streamlit-FF4B4B?style=for-the-badge&logo=streamlit&logoColor=white"/>
  <img src="https://img.shields.io/badge/LightGBM-02569B?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Google_Gemini-886FBF?style=for-the-badge&logo=googlegemini&logoColor=white"/>
  <img src="https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white"/>
  <img src="https://img.shields.io/badge/NumPy-013243?style=for-the-badge&logo=numpy&logoColor=white"/>
  <img src="https://img.shields.io/badge/Plotly-3F4F75?style=for-the-badge&logo=plotly&logoColor=white"/>
  <img src="https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Project-Independent_Case_Study-0071CE?style=flat-square"/>
  <img src="https://img.shields.io/badge/Dataset-Walmart_M5-FFC220?style=flat-square"/>
  <img src="https://img.shields.io/badge/Forecast_Horizon-28_Days-0071CE?style=flat-square"/>
  <img src="https://img.shields.io/badge/AI-Context_Grounded-886FBF?style=flat-square"/>
</p>

<p align="center">
  <a href="#-project-overview">Overview</a> •
  <a href="#-project-highlights">Highlights</a> •
  <a href="#-system-architecture">Architecture</a> •
  <a href="#-power-bi-dashboard-gallery">Dashboards</a> •
  <a href="#-machine-learning--demand-forecasting">Forecasting</a> •
  <a href="#-streamlit-application">Application</a> •
  <a href="#-generative-ai-business-advisor">Generative AI</a> •
  <a href="#-installation--setup">Setup</a> •
  <a href="#-documentation">Documentation</a>
</p>

---

## 🎯 Project Overview

Retail organizations generate massive volumes of sales and operational data. Transforming this information into actionable insights requires an integrated approach to data engineering, business analytics, predictive modeling, and artificial intelligence.

This independent portfolio project demonstrates a complete retail intelligence solution using the Walmart M5 Forecasting Accuracy dataset.

The system integrates:

- Historical retail sales analytics
- PostgreSQL database management
- SQL-based business intelligence
- Excel business reporting
- Interactive Power BI dashboards
- Machine learning-based demand forecasting
- Streamlit analytics application
- Google Gemini-powered business advisor

> This project is an independent historical case study and is not an official Walmart system.

---

## 🚀 Project Highlights

<p align="center">
  <img src="screenshots/project_highlights.png" width="100%" alt="Project Highlights"/>
</p>

| Key Performance Indicator | Result |
|---|---:|
| Historical Sales Observations | 59,181,090 |
| Unique Products | 3,049 |
| Retail Stores | 10 |
| States | 3 |
| Product Categories | 3 |
| Departments | 7 |
| Historical Days | 1,941 |
| Total Estimated Revenue | $191.58 Million |
| Total Units Sold | 66.93 Million |
| Forecasted Demand | 1.32 Million Units |
| LightGBM WAPE | 8.81% |
| Relative WAPE Reduction | 22.58% |
| Power BI Dashboard Pages | 5 |
| Streamlit Application Modules | 4 |

---

## 💼 Business Objectives

| Business Challenge | Proposed Solution |
|---|---|
| Limited sales visibility | Interactive KPI dashboards |
| Complex historical datasets | Python data processing and SQL analytics |
| Regional performance comparison | Store and state-level reporting |
| Demand forecasting errors | LightGBM predictive modeling |
| Manual interpretation of reports | Generative AI business advisor |
| Inventory planning challenges | Aggregated 28-day demand forecasts |
| Fragmented analytical tools | Integrated retail intelligence application |

---

## 🏗️ System Architecture

<p align="center">
  <img src="screenshots/system_architecture.png" width="100%" alt="System Architecture"/>
</p>

The project follows a modular architecture connecting historical data processing, database analytics, business intelligence, predictive modeling, and Generative AI.

```mermaid
flowchart LR
    A[Walmart M5 Dataset] --> B[Python ETL]
    B --> C[Processed Data]
    C --> D[PostgreSQL]
    D --> E[SQL Analytics]
    E --> F[Excel Reports]
    C --> G[Power BI]
    C --> H[LightGBM Forecasting]
    H --> G
    H --> I[Streamlit]
    F --> I
    I --> J[Rule-Based Assistant]
    I --> K[Gemini AI]
    J --> L[Business Insights]
    K --> L
```

---

## 🛠️ Technology Stack

| Domain | Technologies |
|---|---|
| Programming | Python, SQL |
| Data Processing | Pandas, NumPy |
| Database | PostgreSQL, pgAdmin |
| Business Reporting | Microsoft Excel |
| Business Intelligence | Power BI, DAX, Power Query |
| Machine Learning | LightGBM, Scikit-learn |
| Data Visualization | Plotly |
| Application Development | Streamlit |
| Generative AI | Google Gemini API |
| Credential Management | python-dotenv |
| Development Environment | VS Code, Jupyter Notebook |
| Version Control | Git, GitHub |

---

## 📦 Dataset

**Source:** [M5 Forecasting Accuracy — Kaggle](https://www.kaggle.com/competitions/m5-forecasting-accuracy/data)

**Historical Period:** January 29, 2011 – May 22, 2016

| Dataset | Description |
|---|---|
| calendar.csv | Dates, events, and calendar attributes |
| sales_train_evaluation.csv | Historical product-store sales quantities |
| sell_prices.csv | Weekly product selling prices |

The dataset contains historical sales information across California, Texas, and Wisconsin.

The 59.18 million observations represent product-store-day records, including zero-sales observations, rather than individual customer transactions.

---

## ⚙️ Data Engineering & SQL Analytics

### Data Processing

- Dataset exploration and validation
- Missing value assessment
- Memory optimization
- Data cleaning and transformation
- Historical sales data integration
- Estimated revenue calculation
- Analytical data aggregation
- Structured data exports

### Dimensional Data Model

| Table | Type |
|---|---|
| dim_date | Dimension |
| dim_product | Dimension |
| dim_store | Dimension |
| fact_sales | Fact |
| fact_prices | Fact |

### SQL Business Analytics

- Historical revenue analysis
- Monthly and annual sales trends
- Regional performance analysis
- Store-level performance comparison
- Product category analysis
- Department-level performance
- Business KPI calculations

---

## 📊 Power BI Dashboard Gallery

The Power BI report contains five interactive dashboard pages designed to support retail performance monitoring and analytical decision-making.

### 01 — Executive Overview

<p align="center">
  <img src="screenshots/powerbi_01.png" width="100%" alt="Executive Overview Dashboard"/>
</p>

Provides a consolidated view of estimated revenue, sales volume, store performance, and key business indicators.

### 02 — Sales & Trend Analysis

<p align="center">
  <img src="screenshots/powerbi_02.png" width="100%" alt="Sales and Trend Analysis"/>
</p>

Analyzes historical sales trends, revenue patterns, and performance across reporting periods.

### 03 — Regional Performance

<p align="center">
  <img src="screenshots/powerbi_03.png" width="100%" alt="Regional Performance Dashboard"/>
</p>

Compares estimated revenue and sales performance across states and individual retail stores.

### 04 — Category & Department Analysis

<p align="center">
  <img src="screenshots/powerbi_04.png" width="100%" alt="Category and Department Analysis"/>
</p>

Identifies category contributions, department performance, and historical demand patterns.

### 05 — AI Demand Forecasting

<p align="center">
  <img src="screenshots/powerbi_05.png" width="100%" alt="AI Demand Forecasting Dashboard"/>
</p>

Visualizes predicted demand, historical trends, and forecasting model evaluation metrics.

---

## 🤖 Machine Learning & Demand Forecasting

Two forecasting approaches were evaluated:

- **Seasonal Naive:** Traditional forecasting baseline.
- **LightGBM:** Gradient-boosting machine learning model.

<p align="center">
  <img src="screenshots/model_comparison.png" width="100%" alt="Forecasting Model Performance"/>
</p>

### Model Evaluation Results

| Evaluation Metric | Seasonal Naive | LightGBM |
|---|---:|---:|
| MAE | 166.93 | **129.19** |
| RMSE | 308.09 | **200.94** |
| WAPE | 11.38% | **8.81%** |
| Selected Model | No | **Yes** |

> LightGBM achieved an approximately 22.58% relative reduction in WAPE compared with the Seasonal Naive baseline.

### Forecast Results

**Forecast Period:** May 23, 2016 – June 19, 2016

| Category | Forecasted Units | Contribution |
|---|---:|---:|
| FOODS | 898,002 | 68.19% |
| HOUSEHOLD | 299,806 | 22.77% |
| HOBBIES | 119,135 | 9.05% |
| Total | ~1,316,942 | 100% |

Forecasts are generated at the aggregated store-category level.

The reported model improvement represents forecasting error reduction, not verified operational cost savings.

---

## 💻 Streamlit Application

The Streamlit application provides a centralized interface for historical business analytics, predictive forecasting, and AI-generated recommendations.

### Module 01 — Executive Overview

<p align="center">
  <img src="screenshots/streamlit_01.png" width="100%" alt="Streamlit Executive Overview"/>
</p>

- Executive business KPIs
- Interactive filters
- Historical performance visualization

### Module 02 — Sales Intelligence

<p align="center">
  <img src="screenshots/streamlit_02.png" width="100%" alt="Streamlit Sales Intelligence"/>
</p>

- Revenue trend analysis
- Regional performance
- Category-level insights

### Module 03 — Demand Forecasting

<p align="center">
  <img src="screenshots/streamlit_03.png" width="100%" alt="Streamlit Demand Forecasting"/>
</p>

- Historical versus forecasted demand
- Model performance comparison
- Category-level demand projections

### Module 04 — AI Assistant

<p align="center">
  <img src="screenshots/streamlit_04.png" width="100%" alt="Generative AI Business Advisor"/>
</p>

- Rule-based analytical assistant
- Natural language business questions
- Gemini-powered business insights
- Data-grounded recommendations

---

## ✨ Generative AI Business Advisor

The application integrates Google Gemini to transform structured analytical metrics into natural language business insights.

### AI Architecture

```mermaid
flowchart LR
    A[Business Question] --> D[Context-Grounded Prompt]
    B[Historical Business Metrics] --> D
    C[Forecast and Model Metrics] --> D
    D --> E[Google Gemini API]
    E --> F[Business Analysis]
    F --> G[Streamlit Interface]
```

### Supported Capabilities

- Historical revenue interpretation
- Regional and store performance analysis
- Category contribution analysis
- Forecasting model comparison
- Demand forecast interpretation
- Illustrative inventory planning recommendations
- Handling unsupported business questions

### Example Business Questions

> Which product category generates the highest revenue?

> How much has LightGBM improved forecasting performance?

> Which state and store generate the highest estimated revenue?

> What demand planning recommendations can be derived from the 28-day forecast?

### Responsible AI

The system uses dynamically calculated business metrics and context-grounded prompting rather than model fine-tuning.

AI-generated responses require verification before business use. The assistant does not have unrestricted access to the database or live Walmart operations.

---

## 📈 Key Business Insights

### Regional Revenue Performance

| State | Estimated Revenue | Contribution |
|---|---:|---:|
| California | $85.97M | 44.9% |
| Texas | $55.12M | 28.8% |
| Wisconsin | $50.49M | 26.4% |

### Product Category Performance

| Category | Estimated Revenue | Contribution |
|---|---:|---:|
| FOODS | $111.14M | 58.0% |
| HOUSEHOLD | $57.12M | 29.8% |
| HOBBIES | $23.32M | 12.2% |

### Annual Estimated Revenue

| Year | Estimated Revenue |
|---|---:|
| 2011* | $23.89M |
| 2012 | $32.65M |
| 2013 | $35.92M |
| 2014 | $37.86M |
| 2015 | $42.42M |
| 2016* | $18.84M |

*2011 and 2016 represent partial calendar years.*

### Strategic Recommendations

- Prioritize demand monitoring for the FOODS category.
- Investigate regional and store-level performance differences.
- Use LightGBM for demand forecasting within the case study.
- Integrate actual inventory and supplier information before making replenishment decisions.
- Validate AI-generated business recommendations against source data.

---

## 📋 Project Management Approach

The project follows an iterative, Agile-inspired development approach.

| Phase | Deliverable |
|---|---|
| Planning | Business requirements and project scope |
| Data Collection | Historical M5 datasets |
| Data Engineering | Processed analytical datasets |
| Database Development | PostgreSQL and SQL analytics |
| Business Reporting | Excel reports |
| Business Intelligence | Power BI dashboards |
| Predictive Analytics | LightGBM forecasting |
| Application Development | Streamlit application |
| AI Integration | Gemini business advisor |
| Quality Assurance | Functional testing and validation |
| Documentation | Technical and business reports |

---

## 📁 Project Structure

```text
Walmart-AI-Retail-Intelligence/
│
├── ai_assistant/
│   ├── app.py
│   ├── genai_engine.py
│   └── test_gemini.py
│
├── data/
├── excel/
├── models/
├── notebooks/
├── powerbi/
├── sql/
│
├── documentation/
│   ├── Project_Overview.md
│   ├── Business_Requirements.md
│   ├── Technical_Architecture.md
│   ├── Model_Evaluation.md
│   └── Business_Insights.md
│
├── screenshots/
│   ├── project_banner.png
│   ├── project_highlights.png
│   ├── system_architecture.png
│   ├── model_comparison.png
│   ├── powerbi_01.png
│   ├── powerbi_02.png
│   ├── powerbi_03.png
│   ├── powerbi_04.png
│   ├── powerbi_05.png
│   ├── streamlit_01.png
│   ├── streamlit_02.png
│   ├── streamlit_03.png
│   └── streamlit_04.png
│
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

---

## 🚀 Installation & Setup

### Step 1 — Install Dependencies

```bash
python -m pip install -r requirements.txt
```

### Step 2 — Configure Gemini API

Create a local `.env` file using `.env.example` as a reference.

```env
GEMINI_API_KEY=your_api_key_here
```

Obtain an API key from [Google AI Studio](https://aistudio.google.com/).

Never commit your actual API key to GitHub.

### Step 3 — Prepare Data

Download the original M5 dataset from Kaggle, subject to its applicable terms.

Use the project notebooks and SQL scripts to prepare the required analytical datasets and exports.

### Step 4 — Launch Application

From the project root directory:

```bash
python -m streamlit run ai_assistant/app.py
```

Open:

```text
http://localhost:8501
```

The application requires the corresponding analytical CSV files to be available locally.

---

## 📚 Documentation

| Document | Description |
|---|---|
| [Project Overview](documentation/Project_Overview.md) | Objectives, scope, and deliverables |
| [Business Requirements](documentation/Business_Requirements.md) | Stakeholders, requirements, and acceptance criteria |
| [Technical Architecture](documentation/Technical_Architecture.md) | System design and technology integration |
| [Model Evaluation](documentation/Model_Evaluation.md) | Forecasting metrics and model selection |
| [Business Insights](documentation/Business_Insights.md) | Analytical findings and recommendations |

---

## 🔒 Data Security & Responsible AI

- Environment-based API credential management
- Separation of sensitive credentials from source code
- Context-grounded AI responses
- Manual numerical verification
- Transparent historical and forecast reporting
- Exception handling for AI service unavailability

---

## ⚠️ Project Limitations

- Historical data does not represent current Walmart operations.
- Revenue is estimated using historical selling prices.
- The dataset contains partial-year observations.
- Forecasting is performed at an aggregated store-category level.
- Actual inventory, procurement costs, and profit margins are unavailable.
- Generative AI may produce incorrect information.
- Actual operational savings and business improvements have not been measured.
- Production-level deployment is outside the current project scope.

---

## 🔮 Future Enhancements

- Automated ETL pipelines
- Direct PostgreSQL integration
- SKU-level demand forecasting
- Rolling-window time-series validation
- Inventory optimization
- Automated AI response validation
- Cloud deployment
- Model monitoring and retraining

---

## 👨‍💻 Author

<h3 align="center">MD Shakeb Ahmad</h3>

<p align="center">
  B.Tech — Computer Science and Engineering (Data Science)
  <br/>
  Hindustan Institute of Technology and Science, Chennai
</p>

<p align="center">
  Data Analytics • Business Intelligence • Data Science • Artificial Intelligence • Project Management
</p>

<p align="center">
  <a href="https://github.com/shakebahmad02-dot">
    <img src="https://img.shields.io/badge/GitHub-View_Profile-181717?style=for-the-badge&logo=github"/>
  </a>
</p>

---

## 📌 Disclaimer

This project is an independent educational and professional portfolio case study based on the Walmart M5 Forecasting dataset.

It is not affiliated with, commissioned by, or officially endorsed by Walmart. All analytical findings are limited to the historical dataset and the implemented forecasting methodology.

---

<p align="center">
  <strong>Transforming Data into Insights. Insights into Intelligence.</strong>
</p>

<p align="center">
  ⭐ If you find this project useful, consider starring the repository.
</p>

<p align="center">
  <a href="#top">Back to Top ↑</a>
</p>
## Data Availability & Reproducibility

This independent portfolio project uses the historical Walmart M5 Forecasting Accuracy dataset.

**Original Dataset:**  
https://www.kaggle.com/competitions/m5-forecasting-accuracy/data

The public repository includes:

- Python source code
- Data processing and forecasting notebooks
- PostgreSQL and SQL analytics scripts
- Streamlit application source code
- Generative AI integration
- Dashboard screenshots
- Technical and business documentation

The following files are excluded from the public repository:

- Original and processed datasets
- Generated CSV reports
- Trained machine learning model files
- Power BI and Excel project files
- Private API credentials

To reproduce the project, users must obtain the original dataset, execute the data processing and analytical workflows, regenerate the required exports, and configure their own Gemini API key.

This project is an independent educational and professional portfolio case study. It is not affiliated with, endorsed by, or developed on behalf of Walmart Inc.
## License and Data Attribution

The original software and code developed for this
project are licensed under the MIT License.
See the [LICENSE](LICENSE) file for details.

This project uses historical retail data from the
M5 Forecasting - Accuracy competition on Kaggle.

Dataset source:
https://www.kaggle.com/competitions/m5-forecasting-accuracy/data

Third-party datasets, trademarks, logos and other
third-party materials are not covered by the MIT
License and remain subject to their respective
ownership and usage terms.

This project is an independent educational and
professional portfolio case study. It is not
affiliated with, sponsored by, or endorsed by Walmart.

All forecasts and business insights are based on
historical data and do not represent current Walmart
operations or official business forecasts.

---

## Interactive Streamlit Application

The project includes an interactive retail intelligence
and decision-support application with four modules:

- Executive Overview
- Sales Intelligence
- Demand Forecasting
- AI Assistant

### Public Demo Mode

The application uses synthetic retail data by default.
Demo datasets are automatically generated on startup
if the required files are missing.

Public demo forecasts are illustrative and do not
represent validated machine learning predictions.

### Run Locally

Install the application dependencies:

```bash
pip install -r ai_assistant/requirements.txt
```

Launch the application:

```bash
streamlit run ai_assistant/app.py
```

### Original Data Mode

To run the original M5 historical analysis, prepare
the required datasets and set the environment
variable RETAIL_DEMO_MODE to 0.

### Generative AI Integration

The application integrates Google Gemini for
natural-language business insights.

Public demo users must provide their own Gemini API
key to access the generative AI advisor.

The rule-based assistant remains available without
an API key.

### Data Privacy and Security

- Original datasets are excluded from the repository.
- Synthetic demo datasets are generated automatically.
- API credentials are excluded from version control.
- Original forecasting results and synthetic demo
  results are kept separate.

This is an independent educational portfolio project
and is not affiliated with Walmart.