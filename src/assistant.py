
# Building the customer complaints intelligence assistant

import json
from pathlib import Path

from config import client, MODEL

PROJECT_ROOT = Path(__file__).resolve().parent.parent

STATISTICS_FILE = PROJECT_ROOT / "business_statistics.json"


def load_business_statistics():

    with open(STATISTICS_FILE, "r", encoding="utf-8") as file:
        return json.load(file)


def ask_complaint_assistant(user_question):

    business_statistics = load_business_statistics()

    assistant_prompt = f"""
    You are a customer complaints intelligence assistant.

    Use the following verified business statistics:

    {json.dumps(business_statistics, indent=4)}

    User question:
    {user_question}

        Instructions:
    - Answer directly and professionally.
    - Use only the supplied statistics.
    - Use pre-calculated figures for combined totals and percentages.
    - Never invent missing information.
    - Clearly explain when information is unavailable.
    - Distinguish product-level statistics from company-level statistics.
    - Do not confuse forwarding delay with complaint resolution time.
    - When asked about operational risks, consider complaint concentration,
      company concentration, response outcomes, and product-level
      untimely-response rates.
    - Identify specific findings and supporting figures.
    - Separate observed data findings from potential business risks.
    - Do not claim that a risk is directly measured when it is only inferred.
    - Mention sample sizes when available, especially for small groups.
    - Do not present possible causes as proven facts.
    - Highlight discrepancies between related statistics when relevant,
      including the difference between the timely response flag and
      the company response outcome.
    - Remember that days_to_company and forwarding_delay_category
      measure the forwarding interval from complaint receipt to
      sending it to the company. Do not claim forwarding-delay
      data is unavailable. These fields do not measure resolution time.
    - Do not treat timely_response as a measure of days_to_company.
      These are separate metrics and must be interpreted independently.
    """

    try:
        response = client.chat.completions.create(
            model=MODEL,
            messages=[
                {
                    "role": "user",
                    "content": assistant_prompt
                }
            ]
        )

        if response.choices:
            return response.choices[0].message.content

        return "The AI service did not return an answer."

    except Exception as error:
        return f"An error occurred while contacting the AI service: {error}"
