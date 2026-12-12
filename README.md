# 66code API Examples — GPT-6.3 Astra, Claude Fable 5.2, Gemini 4 & Image Generation

Minimal, zero-dependency code examples and client configurations for the [66code](https://66code.cc/?utm_source=github&utm_medium=readme&utm_campaign=66code_examples) OpenAI-compatible and Anthropic-native AI API gateway — one API key across **149 live models** (observed 2026-12-12) including **GPT-6.3 Astra**, **Claude Fable 5.2**, **Gemini 4 Neon**, **DeepSeek V4.1**, **GLM-5.4**, **Kimi K3**, **MiniMax M4**, **Nano Banana 3**, and **GPT-Image 2.6**.

> 中文速览：本仓库提供 [66code](https://66code.cc/?utm_source=github&utm_medium=readme&utm_campaign=66code_examples) 的零依赖最小可跑代码（cURL / Python / Node.js / 流式 SSE / 文生图）与 **Claude Code、Codex、Cursor、Cline、Cherry Studio** 接入配置，一个 Key 同时兼容 OpenAI 与 Anthropic 原生双协议。

---

## Endpoints & Public Operational APIs

| Purpose | URL | Auth |
|---|---|---|
| OpenAI-compatible Chat / Images | `https://api.66code.cc/v1` | `Authorization: Bearer <KEY>` |
| Anthropic-native Messages API | `https://api.66code.cc` (`/v1/messages`) | `x-api-key: <KEY>` + `anthropic-version: 2023-06-01` |
| Live Model Catalog & Pricing JSON | `https://api.66code.cc/api/v1/pricing/models` | Public (no login) |
| Live Channel Health Monitor (32 groups) | `https://api.66code.cc/api/v1/model-plaza/channel-status` | Public (no login) |
| In-Browser 8-Item Fidelity Self-Test | [www.66code.cc/intelligence](https://www.66code.cc/intelligence) | Public UI |

---

## Quick Start (Zero Dependencies)

Export your API key and choose any live model ID from `GET https://api.66code.cc/api/v1/pricing/models`:

```bash
export SIXTY_SIX_CODE_API_KEY="sk-..."

# OpenAI-compatible (defaults to gpt-6.3-astra)
bash examples/openai-compatible-curl.sh
python3 examples/openai-compatible-python.py
python3 examples/openai-streaming-python.py
node examples/openai-compatible-node.mjs

# Anthropic-native Messages API (defaults to claude-fable-5-2)
bash examples/anthropic-native-curl.sh
node examples/anthropic-native-node.mjs

# Image generation (/v1/images/generations — gpt-image-2.6-lite or nano-banana-3)
IMAGE_MODEL_ID="nano-banana-3" bash examples/image-generation-curl.sh
```

Override the model at any time with `MODEL_ID`:

```bash
MODEL_ID="gemini-4-neon" python3 examples/openai-streaming-python.py
MODEL_ID="claude-sonnet-5-5" node examples/anthropic-native-node.mjs
```

---

## Client & IDE Configurations

### 1. Claude Code (Anthropic-native)

```bash
export ANTHROPIC_BASE_URL="https://api.66code.cc"
export ANTHROPIC_AUTH_TOKEN="sk-..."
# Optional: pin a specific model
export ANTHROPIC_MODEL="claude-fable-5-2"
claude
```

### 2. OpenAI Codex CLI

```bash
export OPENAI_BASE_URL="https://api.66code.cc/v1"
export OPENAI_API_KEY="sk-..."
codex --model gpt-6.3-astra
```

### 3. Cursor / Cline / Roo Code / Cherry Studio

- **Provider / Protocol**: OpenAI Compatible (or Anthropic Compatible for `/v1/messages`)
- **Base URL**: `https://api.66code.cc/v1` (OpenAI) or `https://api.66code.cc` (Anthropic)
- **API Key**: Your 66code sub-key (`sk-...`)
- **Model IDs**: Copy exact IDs such as `gpt-6.3-astra`, `claude-fable-5-2`, `claude-sonnet-5-5`, or `gemini-4-neon`.

### 4. Official SDK Drop-In (`base_url` Swap)

**Python (`openai` SDK):**

```python
import os
from openai import OpenAI

client = OpenAI(
    api_key=os.environ["SIXTY_SIX_CODE_API_KEY"],
    base_url="https://api.66code.cc/v1",
)

resp = client.chat.completions.create(
    model="gpt-6.3-astra",
    messages=[{"role": "user", "content": "Hello from Python SDK."}],
)
print(resp.choices[0].message.content)
```

**Node.js / TypeScript (`@anthropic-ai/sdk`):**

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env.SIXTY_SIX_CODE_API_KEY,
  baseURL: "https://api.66code.cc",
});

const msg = await client.messages.create({
  model: "claude-fable-5-2",
  max_tokens: 512,
  messages: [{ role: "user", content: "Hello from Anthropic SDK." }],
});
console.log(msg.content);
```

---

## Popular Live Model IDs & Reference Pricing

Snapshot observed on **2026-12-12** from `GET https://api.66code.cc/api/v1/pricing/models` (149 models total; always verify real-time rates via the public JSON endpoint before production workloads):

| Family | Model ID | Tier | Public Reference Rate (CNY) |
|---|---|---|---|
| **OpenAI GPT-6.3** | `gpt-6.3-astra-lite` | Lite | ¥0.32 / ¥1.60 per 1M tokens |
| **OpenAI GPT-6.3** | `gpt-6.3-astra` | Default | ¥0.64 / ¥3.20 per 1M tokens |
| **OpenAI GPT-6.3** | `gpt-6.3-astra-ent` | Enterprise | ¥2.40 / ¥12.00 per 1M tokens |
| **Anthropic Claude** | `claude-fable-5-2` | Default | ¥4.00 / ¥20.00 per 1M tokens |
| **Anthropic Claude** | `claude-sonnet-5-5` | Default | ¥1.00 / ¥5.00 per 1M tokens |
| **Google Gemini 4** | `gemini-4-neon` | Default | ¥1.50 / ¥7.50 per 1M tokens |
| **DeepSeek** | `deepseek-v4.1-flash` | Default | ¥0.081 / ¥0.326 per 1M tokens |
| **GLM / Kimi / MiniMax** | `glm-5.4`, `kimi-k3`, `minimax-m4` | Default | See live `pricing/models` JSON |
| **Image (Nano Banana)** | `nano-banana-3` | Default | ¥0.12 / image |
| **Image (1K Lite)** | `gpt-image-2.6-lite` (+ 6 other `gpt-image-*-lite` 1K SKUs) | Lite | ¥0.005 / image (1K) |

---

## Examples in This Repository

- [`examples/openai-compatible-curl.sh`](./examples/openai-compatible-curl.sh) — OpenAI `/v1/chat/completions` with `curl`
- [`examples/openai-compatible-python.py`](./examples/openai-compatible-python.py) — Zero-dep Python stdlib call (`gpt-6.3-astra`)
- [`examples/openai-streaming-python.py`](./examples/openai-streaming-python.py) — Zero-dep Python SSE streaming + token usage readout
- [`examples/openai-compatible-node.mjs`](./examples/openai-compatible-node.mjs) — Node.js 18+ built-in `fetch` + usage readout
- [`examples/anthropic-native-curl.sh`](./examples/anthropic-native-curl.sh) — Anthropic `/v1/messages` with `curl` (`claude-fable-5-2`)
- [`examples/anthropic-native-node.mjs`](./examples/anthropic-native-node.mjs) — Node.js 18+ Anthropic Messages API example
- [`examples/image-generation-curl.sh`](./examples/image-generation-curl.sh) — OpenAI-compatible `/v1/images/generations` (`gpt-image-2.6-lite` / `nano-banana-3`)

---

## Troubleshooting & Best Practices (FAQ)

- **`401 Unauthorized` on Anthropic endpoints**: Anthropic `/v1/messages` expects `x-api-key` and `anthropic-version: 2023-06-01`, whereas OpenAI `/v1/chat/completions` expects `Authorization: Bearer <KEY>`.
- **`404 Not Found` (`.../v1/v1/...`)**: Check whether your SDK already appends `/v1`. Anthropic SDKs expect `baseURL = "https://api.66code.cc"` (without `/v1`), while OpenAI SDKs expect `base_url = "https://api.66code.cc/v1"`.
- **`model_not_found`**: Always copy exact IDs from `https://api.66code.cc/api/v1/pricing/models` (for example `claude-fable-5-2` uses hyphens, while `gpt-6.3-astra` uses a dot).
- **Sub-key budget isolation**: Create one sub-key per tool (Claude Code, CI scripts, experiments) with an explicit quota cap so a runaway loop cannot exhaust your account balance.
- **Verify model fidelity yourself**: Run [`llm-downgrade-check`](https://github.com/66code-cc/llm-downgrade-check) from your terminal or use the public UI at [www.66code.cc/intelligence](https://www.66code.cc/intelligence).

---

## Related Open-Source Tools by 66code-cc

All tools below are MIT-licensed and provider-agnostic (work with official OpenAI/Anthropic APIs, self-hosted New API / Sub2API, or 66code):

| Repository | Description |
|---|---|
| [`66code-cc/mcp-openai-image`](https://github.com/66code-cc/mcp-openai-image) | Zero-dependency MCP server for image generation, masked editing & concurrent batch variants in Claude Code, Cursor, Cline & Cherry Studio |
| [`66code-cc/ComfyUI-OpenAI-Image-Relay`](https://github.com/66code-cc/ComfyUI-OpenAI-Image-Relay) | Universal ComfyUI custom nodes for `/v1/images/generations` & `/v1/images/edits` with mask alpha mapping & env-var key safety |
| [`66code-cc/llm-downgrade-check`](https://github.com/66code-cc/llm-downgrade-check) | Zero-dependency CLI (8 deterministic BIG-Bench Hard + shep items at `temperature=0`) to test relays for model fidelity drift |
| [`66code-cc`](https://github.com/66code-cc) | Organization profile & open-source developer tooling index |

---

## Notes & Region Policy

- Pay-as-you-go billing; new accounts include ¥0.80 trial credit for quick endpoint verification.
- On channel failure, routing switches only among backup channels of the same requested model.
- **Region Notice**: Gateway service availability follows upstream provider supported regions (mainland China is not on the supported region list).

## License

[MIT](./LICENSE)
