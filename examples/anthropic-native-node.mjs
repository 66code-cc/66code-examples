// Anthropic-native Messages API example (Node.js 18+ built-in fetch, zero deps)
// Endpoint: https://api.66code.cc/v1/messages
// Usage:
//   export SIXTY_SIX_CODE_API_KEY="sk-..."
//   export MODEL_ID="claude-fable-5-2"
//   node examples/anthropic-native-node.mjs

const apiKey = process.env.SIXTY_SIX_CODE_API_KEY;
const model = process.env.MODEL_ID || "claude-fable-5-2";

if (!apiKey) {
  console.error("Please export SIXTY_SIX_CODE_API_KEY first.");
  process.exit(1);
}

const resp = await fetch("https://api.66code.cc/v1/messages", {
  method: "POST",
  headers: {
    "x-api-key": apiKey,
    "anthropic-version": "2023-06-01",
    "Content-Type": "application/json",
  },
  body: JSON.stringify({
    model,
    max_tokens: 256,
    messages: [{ role: "user", content: "Introduce yourself in one sentence." }],
  }),
});

const data = await resp.json();
if (!resp.ok) {
  console.error("HTTP", resp.status, data);
  process.exit(1);
}
console.log(data.content?.[0]?.text ?? data);
