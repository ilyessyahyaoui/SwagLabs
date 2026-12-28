import os
from pathlib import Path
from dotenv import load_dotenv

PROJECT_ROOT = Path(__file__).resolve().parents[1]
load_dotenv(PROJECT_ROOT / ".env")

URL = os.getenv("URL", "https://www.saucedemo.com/")
BROWSER = os.getenv("BROWSER", "chrome")
STANDARD_USER = os.getenv("STANDARD_USER", "standard_user")
LOCKED_USER = os.getenv("LOCKED_USER", "locked_out_user")
PASSWORD = os.getenv("PASSWORD", "secret_sauce")
FIRST_NAME = os.getenv("FIRST_NAME", "Test")
LAST_NAME = os.getenv("LAST_NAME", "Robot")
POSTAL_CODE = os.getenv("POSTAL_CODE", "44000")
