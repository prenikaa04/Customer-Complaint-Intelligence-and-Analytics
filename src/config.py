# Loading environment variables and configuring OpenRouter

import os
from pathlib import Path
from dotenv import load_dotenv
from openai import OpenAI

# Locate the main project folder
PROJECT_ROOT = Path(__file__).resolve().parent.parent

# Load the API key from the .env file
load_dotenv(PROJECT_ROOT / ".env")

API_KEY = os.getenv("OPENROUTER_API_KEY")

if not API_KEY:
    raise ValueError(
        "OPENROUTER_API_KEY is missing. Please check your .env file."
    )

# Connect to OpenRouter
client = OpenAI(
    base_url="https://openrouter.ai/api/v1",
    api_key=API_KEY
)

MODEL = "openrouter/free"