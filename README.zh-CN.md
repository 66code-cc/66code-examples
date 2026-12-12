# 66code API 接入示例 — GPT-6.3 Astra、Claude Fable 5.2、Gemini 4 与生图接口

> **语言 / Language**：[English](./README.md) | **简体中文**

本仓库提供 [66code](https://66code.cc/?utm_source=github&utm_medium=readme_zh&utm_campaign=66code_examples) 的**零依赖最小可跑代码**与主流客户端接入配置。一个 API Key 同时兼容 **OpenAI 兼容协议**与 **Anthropic 原生协议**，覆盖 **149 个在线模型**（2026-12-12 公开价目实测），包括 **GPT-6.3 Astra**、**Claude Fable 5.2**、**Gemini 4 Neon**、**DeepSeek V4.1**、**GLM-5.4**、**Kimi K3**、**MiniMax M4**、**Nano Banana 3** 与 **GPT-Image 2.6**。

---

## 一、核心接口与免登录公开透明数据

| 用途 | 地址 | 鉴权方式 |
|---|---|---|
| OpenAI 兼容协议（对话 / 生图） | `https://api.66code.cc/v1` | `Authorization: Bearer <KEY>` |
| Anthropic 原生 Messages 协议 | `https://api.66code.cc`（自动拼接 `/v1/messages`） | `x-api-key: <KEY>` + `anthropic-version: 2023-06-01` |
| 实时模型目录与公开价目 JSON | `https://api.66code.cc/api/v1/pricing/models` | 公开免登录 |
| 实时通道健康探活（32 组） | `https://api.66code.cc/api/v1/model-plaza/channel-status` | 公开免登录 |
| 浏览器 8 题基准自测 | [www.66code.cc/intelligence](https://www.66code.cc/intelligence) | 公开页面 |

---

## 二、1 分钟快速跑通（零第三方依赖）

先设置你的 API Key（模型 ID 以 `GET https://api.66code.cc/api/v1/pricing/models` 实时返回为准）：

```bash
export SIXTY_SIX_CODE_API_KEY="sk-..."

# OpenAI 兼容协议（默认调用 gpt-6.3-astra）
bash examples/openai-compatible-curl.sh
python3 examples/openai-compatible-python.py
python3 examples/openai-streaming-python.py
node examples/openai-compatible-node.mjs

# Anthropic 原生协议（默认调用 claude-fable-5-2）
bash examples/anthropic-native-curl.sh
node examples/anthropic-native-node.mjs

# 文生图接口（/v1/images/generations，默认 gpt-image-2.6-lite，可切 nano-banana-3）
IMAGE_MODEL_ID="nano-banana-3" bash examples/image-generation-curl.sh
```

通过 `MODEL_ID` 随时切换任意模型：

```bash
MODEL_ID="gemini-4-neon" python3 examples/openai-streaming-python.py
MODEL_ID="claude-sonnet-5-5" node examples/anthropic-native-node.mjs
```

---

## 三、主流 IDE 与 Agent 客户端配置

### 1. Claude Code（Anthropic 原生协议）

```bash
export ANTHROPIC_BASE_URL="https://api.66code.cc"
export ANTHROPIC_AUTH_TOKEN="sk-..."
# 可选：指定模型
export ANTHROPIC_MODEL="claude-fable-5-2"
claude
```

> 注意：`ANTHROPIC_BASE_URL` 填根地址 `https://api.66code.cc`，**不要**多加 `/v1`。

### 2. OpenAI Codex CLI

```bash
export OPENAI_BASE_URL="https://api.66code.cc/v1"
export OPENAI_API_KEY="sk-..."
codex --model gpt-6.3-astra
```

### 3. Cursor / Cline / Roo Code / Cherry Studio

- **协议类型**：OpenAI 兼容（调用 Claude 原生接口时选 Anthropic 兼容）
- **Base URL**：OpenAI 协议填 `https://api.66code.cc/v1`；Anthropic 协议填 `https://api.66code.cc`
- **API Key**：你的 66code 子 Key（`sk-...`）
- **常用模型 ID**：`gpt-6.3-astra`、`claude-fable-5-2`、`claude-sonnet-5-5`、`gemini-4-neon`、`deepseek-v4.1-flash`

### 4. 官方 SDK 直接替换 `base_url`

**Python（`openai` 官方库）：**

```python
import os
from openai import OpenAI

client = OpenAI(
    api_key=os.environ["SIXTY_SIX_CODE_API_KEY"],
    base_url="https://api.66code.cc/v1",
)

resp = client.chat.completions.create(
    model="gpt-6.3-astra",
    messages=[{"role": "user", "content": "用两句话介绍一下提示词缓存。"}],
)
print(resp.choices[0].message.content)
```

**Node.js / TypeScript（`@anthropic-ai/sdk` 官方库）：**

```ts
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: process.env.SIXTY_SIX_CODE_API_KEY,
  baseURL: "https://api.66code.cc",
});

const msg = await client.messages.create({
  model: "claude-fable-5-2",
  max_tokens: 512,
  messages: [{ role: "user", content: "用两句话介绍一下自己。" }],
});
console.log(msg.content);
```

---

## 四、热门在线模型 ID 与公开参考价

以下快照采自 **2026-12-12** 公开价目接口 `GET https://api.66code.cc/api/v1/pricing/models`（共 149 个模型；生产调用前请始终以实时接口返回为准）：

| 厂牌系列 | 模型 ID | 档位 | 公开参考价（人民币） |
|---|---|---|---|
| **OpenAI GPT-6.3** | `gpt-6.3-astra-lite` | 轻享 | ¥0.32 / ¥1.60 每百万 Token |
| **OpenAI GPT-6.3** | `gpt-6.3-astra` | 默认 | ¥0.64 / ¥3.20 每百万 Token |
| **OpenAI GPT-6.3** | `gpt-6.3-astra-ent` | 企业 | ¥2.40 / ¥12.00 每百万 Token |
| **Anthropic Claude** | `claude-fable-5-2` | 默认 | ¥4.00 / ¥20.00 每百万 Token |
| **Anthropic Claude** | `claude-sonnet-5-5` | 默认 | ¥1.00 / ¥5.00 每百万 Token |
| **Google Gemini 4** | `gemini-4-neon` | 默认 | ¥1.50 / ¥7.50 每百万 Token |
| **DeepSeek** | `deepseek-v4.1-flash` | 默认 | ¥0.081 / ¥0.326 每百万 Token |
| **GLM / Kimi / MiniMax** | `glm-5.4`、`kimi-k3`、`minimax-m4` | 默认 | 见实时 `pricing/models` JSON |
| **生图（Nano Banana）** | `nano-banana-3` | 默认 | ¥0.12 / 张 |
| **生图（1K 轻享）** | `gpt-image-2.6-lite`（另含 6 个 `gpt-image-*-lite` 1K SKU） | 轻享 | ¥0.005 / 张（1K） |

---

## 五、本仓库脚本清单

- [`examples/openai-compatible-curl.sh`](./examples/openai-compatible-curl.sh) — cURL 调用 OpenAI `/v1/chat/completions`
- [`examples/openai-compatible-python.py`](./examples/openai-compatible-python.py) — Python 标准库零依赖调用（`gpt-6.3-astra`）
- [`examples/openai-streaming-python.py`](./examples/openai-streaming-python.py) — Python 零依赖 SSE 流式输出 + Token 用量打印
- [`examples/openai-compatible-node.mjs`](./examples/openai-compatible-node.mjs) — Node.js 18+ 内置 `fetch` 调用 + 用量打印
- [`examples/anthropic-native-curl.sh`](./examples/anthropic-native-curl.sh) — cURL 调用 Anthropic `/v1/messages`（`claude-fable-5-2`）
- [`examples/anthropic-native-node.mjs`](./examples/anthropic-native-node.mjs) — Node.js 18+ 调用 Anthropic Messages API
- [`examples/image-generation-curl.sh`](./examples/image-generation-curl.sh) — cURL 调用 `/v1/images/generations`（`gpt-image-2.6-lite` / `nano-banana-3`）

---

## 六、常见问题排查（FAQ）

- **Anthropic 接口报 `401 Unauthorized`**：`/v1/messages` 使用 `x-api-key` + `anthropic-version: 2023-06-01`，而 OpenAI `/v1/chat/completions` 使用 `Authorization: Bearer <KEY>`，不要混用。
- **报 `404 Not Found`（出现 `/v1/v1` 重复拼接）**：检查客户端或 SDK 是否自动补 `/v1`。Anthropic SDK 填 `https://api.66code.cc`（不带 `/v1`），OpenAI SDK 填 `https://api.66code.cc/v1`。
- **报 `model_not_found`**：从 `https://api.66code.cc/api/v1/pricing/models` 复制精确模型名（例如 `claude-fable-5-2` 用短横线，而 `gpt-6.3-astra` 用小数点）。
- **子 Key 额度隔离**：建议按场景（Claude Code、脚本批跑、实验）分别建子 Key 并设独立额度上限，避免脚本死循环烧光主余额。
- **自测模型是否掉智/偷换**：可在本地跑开源命令行工具 [`llm-downgrade-check`](https://github.com/66code-cc/llm-downgrade-check)，或在浏览器打开 [www.66code.cc/intelligence](https://www.66code.cc/intelligence) 用自己的 Key 逐题实测。

---

## 七、66code-cc 开源开发者工具矩阵

以下项目全部采用 MIT 协议且**不绑定任何特定网关**（支持官方 API、自建 New API / Sub2API 或 66code）：

| 仓库 | 说明 |
|---|---|
| [`66code-cc/mcp-openai-image`](https://github.com/66code-cc/mcp-openai-image)（[中文说明](https://github.com/66code-cc/mcp-openai-image/blob/main/README.zh-CN.md)） | 零依赖 MCP 生图/改图服务，在 Claude Code / Cursor / Cline / Cherry Studio 内直接生图与批量出变体 |
| [`66code-cc/ComfyUI-OpenAI-Image-Relay`](https://github.com/66code-cc/ComfyUI-OpenAI-Image-Relay)（[中文说明](https://github.com/66code-cc/ComfyUI-OpenAI-Image-Relay/blob/main/README.zh-CN.md)） | 通用 ComfyUI OpenAI 兼容生图与蒙版改图节点，支持 `OPENAI_API_KEY` 环境变量隔离 |
| [`66code-cc/llm-downgrade-check`](https://github.com/66code-cc/llm-downgrade-check)（[中文说明](https://github.com/66code-cc/llm-downgrade-check/blob/main/README.zh-CN.md)） | 零依赖命令行降智检测工具（8 道 BBH + shep 确定性真题，支持双站并排对比） |
| [`66code-cc`](https://github.com/66code-cc) | 组织主页与开源项目索引 |

---

## 说明与地区合规提示

- 按量计费，新账号含 ¥0.80 体验额度便于快速验证连通性。
- 单通道异常时仅在同模型备用通道间切换，不会静默替换为其他模型。
- **地区合规说明**：网关服务可用地区遵循上游厂商支持范围（中国大陆不在支持地区列表内）。

## 开源协议

[MIT](./LICENSE)
