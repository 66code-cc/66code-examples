"""OpenAI-compatible Chat Completions example (Python stdlib only, zero deps).

Endpoint: https://api.66code.cc/v1/chat/completions
Usage:
  export SIXTY_SIX_CODE_API_KEY="sk-..."
  export MODEL_ID="gpt-6.3-astra"
  python examples/openai-compatible-python.py
"""
import json
import os
import urllib.request

api_key = os.environ["SIXTY_SIX_CODE_API_KEY"]
model = os.environ.get("MODEL_ID", "gpt-6.3-astra")

req = urllib.request.Request(
    "https://api.66code.cc/v1/chat/completions",
    data=json.dumps(
        {
            "model": model,
            "messages": [
                {"role": "user", "content": "Introduce yourself in one sentence."}
            ],
        }
    ).encode("utf-8"),
    headers={
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json",
    },
    method="POST",
)

with urllib.request.urlopen(req, timeout=60) as resp:
    payload = json.loads(resp.read().decode("utf-8"))
    print(payload["choices"][0]["message"]["content"])
