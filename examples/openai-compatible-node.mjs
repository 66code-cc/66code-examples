// OpenAI-compatible Chat Completions + usage inspection (Node.js 18+ built-in fetch, zero deps)
// Endpoint: https://api.66code.cc/v1/chat/completions
// Usage:
//   export SIXTY_SIX_CODE_API_KEY="sk-..."
//   export MODEL_ID="gpt-6.3-astra"
//   node examples/openai-compatible-node.mjs

const apiKey = process.env.SIXTY_SIX_CODE_API_KEY;
const model = process.env.MODEL_ID || "gpt-6.3-astra";

if (!apiKey) {
  console.error("Please export SIXTY_SIX_CODE_API_KEY first.");
  process.exit(1);
}

const resp = await fetch("https://api.66code.cc/v1/chat/completions", {
  method: "POST",
  headers: {
    Authorization: `Bearer ${apiKey}`,
    "Content-Type": "application/json",
  },
  body: JSON.stringify({
    model,
    messages: [
      { role: "user", content: "Explain prompt caching in two bullet points." },
    ],
  }),
});

const data = await resp.json();
if (!resp.ok) {
  console.error("HTTP", resp.status, data);
  process.exit(1);
}

console.log(data.choices?.[0]?.message?.content ?? data);
if (data.usage) {
  console.error("\n[usage]", JSON.stringify(data.usage));
}
