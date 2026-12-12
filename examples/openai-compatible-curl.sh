#!/usr/bin/env bash
# OpenAI-compatible Chat Completions example: https://api.66code.cc/v1
# Usage:
#   export SIXTY_SIX_CODE_API_KEY="sk-..."
#   export MODEL_ID="gpt-6.3-astra"
#   bash examples/openai-compatible-curl.sh
set -euo pipefail

: "${SIXTY_SIX_CODE_API_KEY:?Please export SIXTY_SIX_CODE_API_KEY first}"
MODEL_ID="${MODEL_ID:-gpt-6.3-astra}"

curl -sS https://api.66code.cc/v1/chat/completions \
  -H "Authorization: Bearer ${SIXTY_SIX_CODE_API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{\"model\": \"${MODEL_ID}\", \"messages\": [{\"role\": \"user\", \"content\": \"Introduce yourself in one sentence.\"}], \"stream\": false}"
echo
