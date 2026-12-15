"""Load healthcare app configuration from YAML and JSON files."""
import os
from pathlib import Path

import yaml

APP_ROOT = Path(__file__).resolve().parent
DOMAIN = "healthcare"
CONFIG_PATH = APP_ROOT / "config.yaml"
SYSTEM_PROMPT_PATH = APP_ROOT / "system_prompt.json"
DOCS_DIR = APP_ROOT / "../docs"
TOOLS_DIR = APP_ROOT / "tools"


def load_config() -> dict:
    with CONFIG_PATH.open(encoding="utf-8") as f:
        return yaml.safe_load(f)


def load_system_prompt() -> str:
    import json

    with SYSTEM_PROMPT_PATH.open(encoding="utf-8") as f:
        data = json.load(f)
    return data["system_prompt"]


# Per-call LLM / embeddings client limits. The OpenAI SDK defaults (600s timeout,
# 2 retries) let a stalled LiteLLM proxy hang a back-end far past the front-end's
# 120s read timeout, leaving no log line explaining why. Keep
#   (retries + 1) * LLM_TIMEOUT_SECONDS
# well under the front-end timeout; server.py also enforces an overall budget.
LLM_TIMEOUT_SECONDS = float(os.getenv("LLM_TIMEOUT_SECONDS", "40"))
LLM_MAX_RETRIES = int(os.getenv("LLM_MAX_RETRIES", "1"))


def llm_client_kwargs() -> dict:
    """timeout/max_retries kwargs for ChatOpenAI and OpenAIEmbeddings."""
    return {"timeout": LLM_TIMEOUT_SECONDS, "max_retries": LLM_MAX_RETRIES}
