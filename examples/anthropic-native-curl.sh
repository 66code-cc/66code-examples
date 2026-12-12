#!/usr/bin/env bash
# Anthropic-native Messages API example: https://api.66code.cc/v1/messages
# Usage:
#   export SIXTY_SIX_CODE_API_KEY="sk-..."
#   export MODEL_ID="claude-fable-5-2"
#   bash examples/anthropic-native-curl.sh
set -euo pipefail

: "${SIXTY_SIX_CODE_API_KEY:?Please export SIXTY_SIX_CODE_API_KEY first}"
MODEL_ID="${MODEL_ID:-claude-fable-5-2}"

curl -sS https://api.66code.cc/v1/messages \
  -H "x-api-key: ${SIXTY_SIX_CODE_API_KEY}" \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d "{\"model\": \"${MODEL_ID}\", \"max_tokens\": 256, \"messages\": [{\"role\": \"user\", \"content\": \"Introduce yourself in one sentence.\"}]}"
echo
