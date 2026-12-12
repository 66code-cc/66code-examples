#!/usr/bin/env bash
# OpenAI-compatible Image Generation example (/v1/images/generations)
# Works with nano-banana-3, gpt-image-2.6-lite, gpt-image-2.6-flare-ent, etc.
# Usage:
#   export SIXTY_SIX_CODE_API_KEY="sk-..."
#   export IMAGE_MODEL_ID="gpt-image-2.6-lite"   # or nano-banana-3
#   bash examples/image-generation-curl.sh
set -euo pipefail

: "${SIXTY_SIX_CODE_API_KEY:?Please export SIXTY_SIX_CODE_API_KEY first}"
IMAGE_MODEL_ID="${IMAGE_MODEL_ID:-gpt-image-2.6-lite}"

curl -sS https://api.66code.cc/v1/images/generations \
  -H "Authorization: Bearer ${SIXTY_SIX_CODE_API_KEY}" \
  -H "Content-Type: application/json" \
  -d "{\"model\": \"${IMAGE_MODEL_ID}\", \"prompt\": \"Minimalist studio product photo of a matte aluminum mechanical keyboard on white seamless backdrop, soft diffused daylight\", \"size\": \"1024x1024\", \"n\": 1}"
echo
