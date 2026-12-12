"""OpenAI-compatible SSE streaming example for GPT-6.3 Astra / Gemini 4 / DeepSeek.

Zero third-party dependencies (Python 3 standard library only).
Usage:
  export SIXTY_SIX_CODE_API_KEY="sk-..."
  export MODEL_ID="gpt-6.3-astra"
  python examples/openai-streaming-python.py
"""
import json
import os
import sys
import urllib.request

api_key = os.environ["SIXTY_SIX_CODE_API_KEY"]
model = os.environ.get("MODEL_ID", "gpt-6.3-astra")

req = urllib.request.Request(
    "https://api.66code.cc/v1/chat/completions",
    data=json.dumps(
        {
            "model": model,
            "stream": True,
            "stream_options": {"include_usage": True},
            "messages": [
                {
                    "role": "user",
                    "content": "Write a 3-line summary of HTTP Server-Sent Events.",
                }
            ],
        }
    ).encode("utf-8"),
    headers={
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json",
    },
    method="POST",
)

with urllib.request.urlopen(req, timeout=120) as resp:
    for raw_line in resp:
        line = raw_line.decode("utf-8", errors="ignore").strip()
        if not line.startswith("data:"):
            continue
        data = line[5:].strip()
        if data == "[DONE]":
            break
        chunk = json.loads(data)
        choices = chunk.get("choices") or []
        if choices:
            delta = (choices[0].get("delta") or {}).get("content")
            if delta:
                sys.stdout.write(delta)
                sys.stdout.flush()
        usage = chunk.get("usage")
        if usage:
            print(f"\n\n[usage] {json.dumps(usage)}")
