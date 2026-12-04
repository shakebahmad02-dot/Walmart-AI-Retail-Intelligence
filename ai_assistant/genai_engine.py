import os
from pathlib import Path
from dotenv import load_dotenv
from google import genai

BASE_DIR = Path(__file__).resolve().parent.parent

load_dotenv(BASE_DIR / ".env")


def generate_ai_insight(question, data_context, api_key_override=None):

    api_key = api_key_override or os.getenv("GEMINI_API_KEY")

    if not api_key:
        return "Gemini API key is not configured."


    prompt = f"""
    You are a professional retail data analyst
    and business intelligence consultant.

    You are analyzing an independent retail analytics case study.
    Use the dataset label in AVAILABLE DATA. If synthetic, clearly label
    all metrics and forecasts as illustrative, not actual Walmart results.
    Never infer model evaluation scores when unavailable.

    AVAILABLE DATA:
    {data_context}

    USER QUESTION:
    {question}

    INSTRUCTIONS:
    - Use the supplied data for numerical claims.
    - Preserve the exact magnitude and units of supplied numbers.
    - Never confuse millions with billions.
    - Verify numerical consistency before answering.
    - Do not present potential business benefits as achieved results.
    - Do not claim item-level forecasting when only aggregated forecasts are supplied.
    - Treat the forecast period as a historical case study, not an upcoming live forecast.
    - Do not invent statistics or business results.
    - Explain insights in professional language.
    - Provide actionable business recommendations.
    - Distinguish historical data from forecasts.
    - Clearly mention any data limitations.
    - Do not claim access to live Walmart operations.
    - If information is unavailable, say so.
    """

    try:
        client = genai.Client(api_key=api_key)

        response = client.models.generate_content(
            model="gemini-3.5-flash-lite",
            contents=prompt
        )

        return response.text or "No response generated."

    except Exception:

        return (
            "AI service is temporarily unavailable. "
            "Please try again later."
        )