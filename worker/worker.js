/**
 * Syntech Studio · Cloudflare Worker
 * Recebe a foto do ambiente + instruções e pede ao Gemini um redesenho fotorrealista.
 * A chave do Gemini fica só aqui (variável secreta GEMINI_API_KEY), nunca no site.
 *
 * Variáveis:
 *   GEMINI_API_KEY   (secreta, obrigatória)  chave do Google AI Studio
 *   ALLOWED_ORIGINS  (opcional) origens liberadas separadas por vírgula, ex.: https://caiquegomesdev.github.io
 *   APP_CODE         (opcional, secreta) código de acesso que o site envia no cabeçalho X-App-Code
 *   GEMINI_MODEL     (opcional) padrão: gemini-2.5-flash-image
 */
const MAX_BYTES = 7 * 1024 * 1024; // imagem em base64 até ~7 MB
const MAX_VARIATIONS = 3;

function cors(origin, env) {
  const list = (env.ALLOWED_ORIGINS || "").split(",").map(s => s.trim()).filter(Boolean);
  const ok = !list.length || list.includes(origin);
  return {
    ok,
    headers: {
      "Access-Control-Allow-Origin": ok ? (origin || "*") : "null",
      "Access-Control-Allow-Methods": "POST, GET, OPTIONS",
      "Access-Control-Allow-Headers": "Content-Type, X-App-Code",
      "Access-Control-Max-Age": "86400",
      "Vary": "Origin",
    },
  };
}
function json(body, status, headers) {
  return new Response(JSON.stringify(body), { status, headers: { ...headers, "Content-Type": "application/json; charset=utf-8" } });
}

async function callGemini(env, prompt, image, mime) {
  const model = env.GEMINI_MODEL || "gemini-2.5-flash-image";
  const url = `https://generativelanguage.googleapis.com/v1beta/models/${encodeURIComponent(model)}:generateContent`;
  const body = {
    contents: [{ role: "user", parts: [{ text: prompt }, { inlineData: { mimeType: mime, data: image } }] }],
    generationConfig: { responseModalities: ["TEXT", "IMAGE"] },
  };
  const r = await fetch(url, { method: "POST", headers: { "Content-Type": "application/json", "x-goog-api-key": env.GEMINI_API_KEY }, body: JSON.stringify(body) });
  const data = await r.json().catch(() => ({}));
  if (!r.ok) {
    const msg = (data.error && data.error.message) || `Gemini respondeu ${r.status}`;
    const e = new Error(msg); e.status = r.status; throw e;
  }
  const parts = (((data.candidates || [])[0] || {}).content || {}).parts || [];
  let img = null, text = "";
  for (const p of parts) {
    const d = p.inlineData || p.inline_data;
    if (d && d.data && !img) img = { data: d.data, mime: d.mimeType || d.mime_type || "image/png" };
    if (p.text) text += p.text;
  }
  if (!img) {
    const why = ((data.candidates || [])[0] || {}).finishReason || (data.promptFeedback && data.promptFeedback.blockReason) || "sem imagem na resposta";
    const e = new Error("O Gemini não devolveu imagem (" + why + ")."); e.status = 422; throw e;
  }
  return { ...img, text: text.trim() };
}

export default {
  async fetch(request, env) {
    const origin = request.headers.get("Origin") || "";
    const c = cors(origin, env);
    if (request.method === "OPTIONS") return new Response(null, { status: 204, headers: c.headers });
    const path = new URL(request.url).pathname;
    if (request.method === "GET" && (path === "/" || path === "/health"))
      return json({ ok: true, service: "syntech-studio", model: env.GEMINI_MODEL || "gemini-2.5-flash-image", configured: !!env.GEMINI_API_KEY, needsCode: !!env.APP_CODE }, 200, c.headers);
    if (request.method !== "POST" || path !== "/generate") return json({ error: "Rota não encontrada" }, 404, c.headers);
    if (!c.ok) return json({ error: "Origem não autorizada" }, 403, c.headers);
    if (!env.GEMINI_API_KEY) return json({ error: "GEMINI_API_KEY não configurada no Worker" }, 500, c.headers);
    if (env.APP_CODE && request.headers.get("X-App-Code") !== env.APP_CODE) return json({ error: "Código de acesso inválido" }, 401, c.headers);

    let body;
    try { body = await request.json(); } catch { return json({ error: "JSON inválido" }, 400, c.headers); }
    const { image, mime = "image/jpeg", prompt, variations = 1 } = body || {};
    if (typeof image !== "string" || !image.length) return json({ error: "Envie a foto (base64)" }, 400, c.headers);
    if (image.length > MAX_BYTES) return json({ error: "Foto grande demais; reduza para até 2 MB" }, 413, c.headers);
    if (!/^image\/(jpeg|png|webp)$/.test(mime)) return json({ error: "Formato não suportado" }, 415, c.headers);
    if (typeof prompt !== "string" || prompt.length < 10 || prompt.length > 6000) return json({ error: "Instrução inválida" }, 400, c.headers);

    const n = Math.max(1, Math.min(MAX_VARIATIONS, parseInt(variations, 10) || 1));
    const settled = await Promise.allSettled(Array.from({ length: n }, (_, i) =>
      callGemini(env, prompt + (n > 1 ? `\n\nVariation ${i + 1} of ${n}: explore a distinct arrangement.` : ""), image, mime)));
    const results = settled.filter(s => s.status === "fulfilled").map(s => s.value);
    if (!results.length) {
      const err = settled[0].reason || {};
      const st = err.status === 429 ? 429 : err.status === 422 ? 422 : 502;
      return json({ error: err.message || "Falha ao gerar" }, st, c.headers);
    }
    return json({ results, failed: n - results.length }, 200, c.headers);
  },
};
