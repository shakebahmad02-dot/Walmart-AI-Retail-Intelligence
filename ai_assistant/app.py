import streamlit as st
import pandas as pd
import numpy as np
import plotly.express as px
from pathlib import Path
from genai_engine import generate_ai_insight
def build_ai_context(sales, forecast, performance):

    revenue = sales["estimated_revenue"].sum()
    units = sales["total_units_sold"].sum()

    state_revenue = (
        sales.groupby("state_id")
        ["estimated_revenue"].sum()
    )

    category_revenue = (
        sales.groupby("category")
        ["estimated_revenue"].sum()
    )

    store_revenue = (
        sales.groupby("store_id")
        ["estimated_revenue"].sum()
    )

    annual_revenue = (
        sales.groupby("year")
        ["estimated_revenue"].sum()
    )

    forecast_category = (
        forecast.groupby("category")
        ["forecasted_units"].sum()
    )

    context = f"""
    DATASET: Walmart M5 Historical Sales

    HISTORICAL BUSINESS METRICS:
    Total Estimated Revenue: ${revenue:,.2f}
    Total Units Sold: {units:,.0f}
    Total Stores: {sales["store_id"].nunique()}
    Total States: {sales["state_id"].nunique()}
    Total Categories: {sales["category"].nunique()}
    Total Departments: {sales["department"].nunique()}

    REVENUE BY STATE:
    {state_revenue.to_string()}

    REVENUE BY CATEGORY:
    {category_revenue.to_string()}

    REVENUE BY STORE:
    {store_revenue.to_string()}

    ANNUAL ESTIMATED REVENUE:
    {annual_revenue.to_string()}

    DEMAND FORECAST:
    Forecast Horizon: 28 days
    Total Forecasted Units:
    {forecast["forecasted_units"].sum():,.0f}

    FORECAST BY CATEGORY:
    {forecast_category.to_string()}

    MODEL PERFORMANCE:
    {performance.to_string(index=False)}

    DATA LIMITATIONS:
    Historical data from 2011 to 2016.
    2011 and 2016 are partial years.
    Revenue is estimated using selling prices.
    Forecasts are predictions, not actual sales.
    No live inventory or operational data.
    Independent case study, not an official
    Walmart system.
    """

    return context

# Application configuration
st.set_page_config(
    page_title="Walmart AI Retail Intelligence",
    page_icon="📊",
    layout="wide",
    initial_sidebar_state="expanded"
)

# Project directory
BASE_DIR = Path(__file__).resolve().parent.parent
# Load project datasets
@st.cache_data
def load_data():

    monthly_sales = pd.read_csv(
        BASE_DIR / "excel/exports/monthly_sales_report.csv"
    )

    forecast = pd.read_csv(
        BASE_DIR / "powerbi/demand_forecast.csv"
    )

    forecast_trend = pd.read_csv(
        BASE_DIR / "powerbi/historical_forecast_trend.csv"
    )

    model_performance = pd.read_csv(
        BASE_DIR / "powerbi/model_performance.csv"
    )

    stores = pd.read_csv(
        BASE_DIR / "data/processed/dim_store.csv"
    )

    return (
        monthly_sales,
        forecast,
        forecast_trend,
        model_performance,
        stores
    )


(
    monthly_sales,
    forecast,
    forecast_trend,
    model_performance,
    stores
) = load_data()


# Application header
st.title("WALMART | AI RETAIL INTELLIGENCE")

st.subheader(
    "Intelligent Analytics & Decision Support System"
)

st.caption(
    "Independent Retail Analytics Case Study | Walmart M5 Dataset"
)

st.divider()

# Sidebar navigation
st.sidebar.title("Navigation")

page = st.sidebar.radio(
    "Select Module",
    [
        "Executive Overview",
        "Sales Intelligence",
        "Demand Forecasting",
        "AI Assistant"
    ]
)

# Application pages
if page == "Executive Overview":

    st.header("Executive Overview")
    st.caption("Walmart Retail Intelligence | Independent Case Study")

    # Interactive filters
    f1, f2, f3 = st.columns(3)

    with f1:
        year = st.selectbox(
            "Select Year",
            ["All"] + sorted(monthly_sales["year"].unique().tolist())
        )

    with f2:
        state = st.selectbox(
            "Select State",
            ["All"] + sorted(monthly_sales["state_id"].unique().tolist())
        )

    with f3:
        category = st.selectbox(
            "Select Category",
            ["All"] + sorted(monthly_sales["category"].unique().tolist())
        )

    # Apply filters
    filtered = monthly_sales.copy()

    if year != "All":
        filtered = filtered[filtered["year"] == year]

    if state != "All":
        filtered = filtered[filtered["state_id"] == state]

    if category != "All":
        filtered = filtered[filtered["category"] == category]

    # Calculate KPIs
    revenue = filtered["estimated_revenue"].sum()
    units = filtered["total_units_sold"].sum()
    total_stores = filtered["store_id"].nunique()
    revenue_per_unit = revenue / units if units else 0

    # KPI cards
    c1, c2, c3, c4 = st.columns(4)

    c1.metric("Estimated Revenue", f"${revenue / 1e6:,.2f}M")
    c2.metric("Units Sold", f"{units / 1e6:,.2f}M")
    c3.metric("Total Stores", total_stores)
    c4.metric("Revenue per Unit", f"${revenue_per_unit:,.2f}")

    st.divider()

    # Monthly revenue trend
    monthly_trend = (
        filtered.groupby("year_month", as_index=False)
        ["estimated_revenue"].sum()
        .sort_values("year_month")
    )

    fig_trend = px.line(
        monthly_trend,
        x="year_month",
        y="estimated_revenue",
        title="Monthly Estimated Revenue Trend",
        markers=True,
        color_discrete_sequence=["#0071CE"],
        labels={
            "year_month": "Month",
            "estimated_revenue": "Estimated Revenue ($)"
        }
    )

    st.plotly_chart(fig_trend, use_container_width=True)

    # Regional and category analysis
    left, right = st.columns(2)

    with left:

        state_revenue = (
            filtered.groupby("state_id", as_index=False)
            ["estimated_revenue"].sum()
        )

        fig_state = px.bar(
            state_revenue,
            x="state_id",
            y="estimated_revenue",
            title="Estimated Revenue by State",
            color_discrete_sequence=["#0071CE"]
        )

        st.plotly_chart(fig_state, use_container_width=True)

    with right:

        category_revenue = (
            filtered.groupby("category", as_index=False)
            ["estimated_revenue"].sum()
        )

        fig_category = px.pie(
            category_revenue,
            names="category",
            values="estimated_revenue",
            title="Revenue Contribution by Category",
            hole=0.5,
            color_discrete_sequence=[
                "#0071CE",
                "#004C91",
                "#FFB81C"
            ]
        )

        st.plotly_chart(fig_category, use_container_width=True)

    st.caption(
        "Source: Walmart M5 historical sales dataset. "
        "2011 and 2016 represent partial-year data."
    )
elif page == "Sales Intelligence":

    st.header("Sales Intelligence")

    st.caption(
        "Historical Sales Performance | Retail Analytics"
    )

    sales_data = pd.read_csv(
        BASE_DIR / "excel" / "exports" /
        "monthly_sales_report.csv"
    )

    # Interactive filters
    col1, col2, col3 = st.columns(3)

    with col1:
        year = st.selectbox(
            "Select Year",
            ["All"] + sorted(
                sales_data["year"].unique().tolist()
            )
        )

    with col2:
        state = st.selectbox(
            "Select State",
            ["All"] + sorted(
                sales_data["state_id"].unique().tolist()
            )
        )

    with col3:
        category = st.selectbox(
            "Select Category",
            ["All"] + sorted(
                sales_data["category"].unique().tolist()
            )
        )

    filtered_sales = sales_data.copy()

    if year != "All":
        filtered_sales = filtered_sales[
            filtered_sales["year"] == year
        ]

    if state != "All":
        filtered_sales = filtered_sales[
            filtered_sales["state_id"] == state
        ]

    if category != "All":
        filtered_sales = filtered_sales[
            filtered_sales["category"] == category
        ]

    # KPI calculations
    revenue = filtered_sales["estimated_revenue"].sum()
    units = filtered_sales["total_units_sold"].sum()

    k1, k2, k3 = st.columns(3)

    k1.metric("Estimated Revenue", f"${revenue:,.0f}")
    k2.metric("Units Sold", f"{units:,.0f}")
    k3.metric(
        "Revenue per Unit",
        f"${revenue / units:,.2f}" if units else "$0.00"
    )

    st.divider()

    # Annual revenue performance
    annual_sales = filtered_sales.groupby(
        "year", as_index=False
    )["estimated_revenue"].sum()

    fig_annual = px.bar(
        annual_sales,
        x="year",
        y="estimated_revenue",
        title="Annual Estimated Revenue",
        color_discrete_sequence=["#0071CE"]
    )

    st.plotly_chart(fig_annual, use_container_width=True)

    left, right = st.columns(2)

    # Store performance
    with left:

        store_sales = filtered_sales.groupby(
            "store_id", as_index=False
        )["estimated_revenue"].sum()

        store_sales = store_sales.sort_values(
            "estimated_revenue"
        )

        fig_store = px.bar(
            store_sales,
            x="estimated_revenue",
            y="store_id",
            orientation="h",
            title="Revenue by Store",
            color_discrete_sequence=["#004C91"]
        )

        st.plotly_chart(
            fig_store, use_container_width=True
        )

    # Department performance
    with right:

        department_sales = filtered_sales.groupby(
            "department", as_index=False
        )["estimated_revenue"].sum()

        department_sales = department_sales.sort_values(
            "estimated_revenue"
        )

        fig_department = px.bar(
            department_sales,
            x="estimated_revenue",
            y="department",
            orientation="h",
            title="Revenue by Department",
            color_discrete_sequence=["#0071CE"]
        )

        st.plotly_chart(
            fig_department, use_container_width=True
        )

    st.subheader("Detailed Sales Report")

    st.dataframe(
        filtered_sales,
        use_container_width=True,
        hide_index=True
    )

    st.caption(
        "Source: Walmart M5 historical sales dataset. "
        "2011 and 2016 represent partial-year data."
    )
elif page == "Demand Forecasting":

    st.header("AI Demand Forecasting")

    st.caption(
        "Predictive Analytics | 28-Day Demand Forecast"
    )

    # Load forecasting datasets
    forecast_data = pd.read_csv(
        BASE_DIR / "powerbi" / "demand_forecast.csv"
    )

    trend_data = pd.read_csv(
        BASE_DIR / "powerbi" /
        "historical_forecast_trend.csv"
    )

    performance = pd.read_csv(
        BASE_DIR / "powerbi" / "model_performance.csv"
    )

    forecast_data["date"] = pd.to_datetime(
        forecast_data["date"]
    )

    trend_data["date"] = pd.to_datetime(
        trend_data["date"]
    )

    for column in ["actual_units", "forecasted_units"]:
        trend_data[column] = pd.to_numeric(
            trend_data[column], errors="coerce"
        )

    # Identify deployed forecasting model
    model_name = forecast_data["model_name"].iloc[0]

    selected = performance[
        performance["model_name"] == model_name
    ].iloc[0]

    # KPI cards
    k1, k2, k3, k4 = st.columns(4)

    k1.metric(
        "Forecasted Units",
        f"{forecast_data['forecasted_units'].sum():,.0f}"
    )

    k2.metric(
        "Forecast Horizon",
        f"{forecast_data['date'].nunique()} Days"
    )

    k3.metric(
        "Model WAPE",
        f"{selected['WAPE (%)']:.2f}%"
    )

    k4.metric(
        "Model RMSE",
        f"{selected['RMSE']:.2f}"
    )

    st.success(f"Selected Forecasting Model: {model_name}")

    st.divider()

    # Interactive filters
    col1, col2 = st.columns(2)

    with col1:
        state = st.selectbox(
            "Select State",
            ["All"] + sorted(
                forecast_data["state_id"].unique().tolist()
            )
        )

    with col2:
        category = st.selectbox(
            "Select Category",
            ["All"] + sorted(
                forecast_data["category"].unique().tolist()
            )
        )

    filtered_forecast = forecast_data.copy()
    filtered_trend = trend_data.copy()

    if state != "All":
        filtered_forecast = filtered_forecast[
            filtered_forecast["state_id"] == state
        ]

        filtered_trend = filtered_trend[
            filtered_trend["state_id"] == state
        ]

    if category != "All":
        filtered_forecast = filtered_forecast[
            filtered_forecast["category"] == category
        ]

        filtered_trend = filtered_trend[
            filtered_trend["category"] == category
        ]

    st.metric(
        "Forecasted Units — Selected Segment",
        f"{filtered_forecast['forecasted_units'].sum():,.0f}"
    )

    # Historical vs forecasted demand
    recent_trend = filtered_trend[
        filtered_trend["date"] >= "2016-03-01"
    ]

    daily_trend = recent_trend.groupby("date")[
        ["actual_units", "forecasted_units"]
    ].sum(min_count=1).reset_index()

    fig_trend = px.line(
        daily_trend,
        x="date",
        y=["actual_units", "forecasted_units"],
        title="Historical vs Forecasted Demand",
        color_discrete_sequence=["#0071CE", "#004C91"],
        labels={
            "value": "Units",
            "date": "Date",
            "variable": "Demand Type"
        }
    )

    st.plotly_chart(
        fig_trend, use_container_width=True
    )

    left, right = st.columns(2)

    # Category-wise demand forecast
    with left:

        category_forecast = filtered_forecast.groupby(
            "category", as_index=False
        )["forecasted_units"].sum()

        fig_category = px.bar(
            category_forecast,
            x="category",
            y="forecasted_units",
            title="Forecasted Demand by Category",
            color_discrete_sequence=["#0071CE"]
        )

        st.plotly_chart(
            fig_category, use_container_width=True
        )

    # Model performance comparison
    with right:

        fig_model = px.bar(
            performance,
            x="model_name",
            y="WAPE (%)",
            title="Model Performance — Lower is Better",
            color="model_name",
            color_discrete_sequence=[
                "#0071CE", "#004C91"
            ],
            text_auto=".2f"
        )

        fig_model.update_layout(showlegend=False)

        st.plotly_chart(
            fig_model, use_container_width=True
        )

    st.subheader("Model Evaluation Results")

    st.dataframe(
        performance,
        use_container_width=True,
        hide_index=True
    )

    st.subheader("Detailed Demand Forecast")

    st.dataframe(
        filtered_forecast,
        use_container_width=True,
        hide_index=True
    )

    st.download_button(
        label="Download Demand Forecast",
        data=filtered_forecast.to_csv(index=False),
        file_name="walmart_demand_forecast.csv",
        mime="text/csv"
    )

    st.caption(
        "Forecast period: 23 May to 19 June 2016. "
        "Independent case study using historical Walmart M5 data."
    )
elif page == "AI Assistant":

    st.header("AI Retail Intelligence Assistant")

    st.caption(
        "Interactive Analytics | Business Decision Support"
    )

    # Load project datasets
    sales_data = pd.read_csv(
        BASE_DIR / "excel" / "exports" /
        "monthly_sales_report.csv"
    )

    forecast_data = pd.read_csv(
        BASE_DIR / "powerbi" / "demand_forecast.csv"
    )

    performance = pd.read_csv(
        BASE_DIR / "powerbi" / "model_performance.csv"
    )

    st.info(
        "Ask questions about historical sales, "
        "regional performance, demand forecasting "
        "and business recommendations."
    )

    # Suggested business questions
    questions = [
        "What is the total estimated revenue?",
        "How many units were sold?",
        "Which state generates the highest revenue?",
        "Which store performs the best?",
        "Which category generates the highest revenue?",
        "What is the forecasted demand?",
        "Which forecasting model performs better?",
        "What are the business recommendations?"
    ]

    selected_question = st.selectbox(
        "Suggested Questions",
        ["Choose a question"] + questions
    )

    user_question = st.text_input(
        "Ask your own question"
    )

    if st.button("Generate Insights", type="primary"):

        question = (
            user_question
            if user_question.strip()
            else selected_question
        ).lower()

        total_revenue = sales_data[
            "estimated_revenue"
        ].sum()

        total_units = sales_data[
            "total_units_sold"
        ].sum()

        state_revenue = sales_data.groupby(
            "state_id"
        )["estimated_revenue"].sum()

        store_revenue = sales_data.groupby(
            "store_id"
        )["estimated_revenue"].sum()

        category_revenue = sales_data.groupby(
            "category"
        )["estimated_revenue"].sum()

        forecast_units = forecast_data[
            "forecasted_units"
        ].sum()

        best_model = performance.loc[
            performance["WAPE (%)"].idxmin()
        ]

        st.subheader("Assistant Response")

        if "recommend" in question:

            st.markdown(
                f"""
                ### Business Recommendations

                - Prioritize demand planning for
                  **{category_revenue.idxmax()}**,
                  the highest-revenue category.

                - Investigate successful sales practices
                  in **{store_revenue.idxmax()}**.

                - Use **{best_model['model_name']}**
                  for demand forecasting based on its
                  lower evaluation error.

                - Plan for approximately
                  **{forecast_units:,.0f} units**
                  during the historical forecast period.

                - Review inventory availability before
                  making replenishment decisions.
                """
            )

        elif "model" in question or "wape" in question:

            st.success(
                f"The best-performing model is "
                f"{best_model['model_name']} with "
                f"a WAPE of "
                f"{best_model['WAPE (%)']:.2f}% "
                f"and RMSE of "
                f"{best_model['RMSE']:.2f}."
            )

        elif "forecast" in question or "predict" in question:

            st.success(
                f"The model forecasts approximately "
                f"{forecast_units:,.0f} units "
                f"for the 28-day period from "
                f"23 May to 19 June 2016."
            )

        elif "state" in question:

            st.success(
                f"{state_revenue.idxmax()} generates "
                f"the highest estimated revenue of "
                f"${state_revenue.max():,.2f}."
            )

        elif "store" in question:

            st.success(
                f"{store_revenue.idxmax()} is the "
                f"highest-revenue store, generating "
                f"${store_revenue.max():,.2f}."
            )

        elif "category" in question:

            st.success(
                f"{category_revenue.idxmax()} is the "
                f"highest-revenue category, generating "
                f"${category_revenue.max():,.2f}."
            )

        elif "units" in question:

            st.success(
                f"Total historical units sold: "
                f"{total_units:,.0f}."
            )

        elif "revenue" in question:

            st.success(
                f"Total historical estimated revenue: "
                f"${total_revenue:,.2f}."
            )

        else:

            st.warning(
                "Please ask a supported question about "
                "sales, revenue, stores, categories, "
                "forecasting or model performance."
            )

    st.divider()

    st.caption(
        "Data-driven analytics assistant | "
        "Independent Walmart M5 case study | "
        "Historical data, not live Walmart operations."
    )
if page == "AI Assistant":

    st.divider()

    st.subheader("Generative AI Business Advisor")

    st.caption(
        "Powered by Google Gemini | "
        "Data-driven business intelligence"
    )

    ai_question = st.text_area(
        "Ask a business question",
        placeholder="What strategies should we consider based on forecasted demand?",
        key="genai_question"
    )

    if st.button(
        "Generate AI Analysis",
        key="genai_button"
    ):

        if not ai_question.strip():

            st.warning("Please enter a question.")

        else:

            with st.spinner("Analyzing retail data..."):

                sales_data = pd.read_csv(
                    BASE_DIR / "excel/exports/monthly_sales_report.csv"
                )

                forecast_data = pd.read_csv(
                    BASE_DIR / "powerbi/demand_forecast.csv"
                )

                performance_data = pd.read_csv(
                    BASE_DIR / "powerbi/model_performance.csv"
                )

                context = build_ai_context(
                    sales_data,
                    forecast_data,
                    performance_data
                )

                answer = generate_ai_insight(
                    ai_question,
                    context
                )

            st.markdown(answer)

    st.caption(
        "AI-generated insights should be verified "
        "before making business decisions."
    )