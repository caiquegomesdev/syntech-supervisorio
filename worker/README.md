# Syntech Studio · Worker do Gemini

Objetivo: ligar o Syntech Studio (`layout.html`) ao Google Gemini sem expor a chave no GitHub Pages. O site envia a foto para este Worker; o Worker chama o Gemini com a chave guardada como segredo e devolve a imagem.

## Pré-requisitos

- Conta Google (para o Google AI Studio)
- Conta Cloudflare gratuita
- Node.js 18+ no computador

## Passo 1 · Criar a chave do Gemini

1. Acesse https://aistudio.google.com/apikey e clique em **Create API key**.
2. Copie a chave. Não cole em arquivo, chat ou commit.
3. Geração de imagem pode exigir faturamento ativo no projeto do Google Cloud dependendo do modelo e da cota. Confira a página de preços do Gemini antes de liberar para a equipe.

## Passo 2 · Publicar o Worker

```bash
cd worker
npx wrangler login                     # abre o navegador para autorizar a Cloudflare
npx wrangler secret put GEMINI_API_KEY # cole a chave quando pedir
npx wrangler secret put APP_CODE       # opcional: código que a equipe digita no site
npx wrangler deploy
```

O deploy mostra o endereço, por exemplo `https://syntech-studio.SEU-USUARIO.workers.dev`.

## Passo 3 · Validar

```bash
curl https://syntech-studio.SEU-USUARIO.workers.dev/health
```

Esperado: `{"ok":true,"configured":true,...}`. Se `configured` vier `false`, a chave não foi gravada.

## Passo 4 · Conectar o site

1. Abra https://caiquegomesdev.github.io/syntech-supervisorio/layout.html
2. **Configurar IA** → cole o endereço do Worker → (código de acesso, se criou) → **Testar conexão** → **Salvar**.
3. Envie uma foto, escolha espaço e objetivos, clique em **Gerar proposta**.

## Configuração (`wrangler.toml`)

| Variável | Tipo | Uso |
|---|---|---|
| `GEMINI_API_KEY` | segredo | Chave do Google AI Studio (obrigatória) |
| `APP_CODE` | segredo | Código de acesso exigido no cabeçalho `X-App-Code` (recomendado, evita uso por terceiros) |
| `ALLOWED_ORIGINS` | texto | Sites liberados, separados por vírgula. Padrão: `https://caiquegomesdev.github.io` |
| `GEMINI_MODEL` | texto | `gemini-2.5-flash-image` (padrão, mais barato). Alternativas: `gemini-3.1-flash-image-preview`, `gemini-3-pro-image-preview` (melhor fidelidade, mais caro) |

Para trocar o modelo: altere `GEMINI_MODEL` e rode `npx wrangler deploy` de novo.

## Possíveis erros

| Mensagem no site | Causa | Correção |
|---|---|---|
| Este site não está liberado no Worker | Origem fora de `ALLOWED_ORIGINS` | Inclua o domínio e faça deploy |
| Código de acesso inválido | `APP_CODE` diferente do digitado | Ajuste em Configurar IA |
| Limite de uso do Gemini atingido (429) | Cota do plano | Aguarde ou ative faturamento |
| O Gemini não devolveu imagem (SAFETY / sem imagem) | Filtro de segurança ou instrução ambígua | Troque a foto (sem pessoas) ou simplifique as instruções |
| Não consegui falar com o Worker | Endereço errado ou Worker fora | Rode o `/health` do Passo 3 |

## Cuidados

- A chave fica só no Worker. Nunca coloque no `layout.html` nem no repositório.
- `ALLOWED_ORIGINS` limita navegadores, não scripts. Use `APP_CODE` e acompanhe o consumo no Google AI Studio.
- Fotos são enviadas ao Google para processamento. Evite pessoas, documentos de clientes e placas com dados sensíveis.
- Imagens geradas pelo Gemini levam marca d'água digital SynthID (invisível).
- O resultado é visualização conceitual: não substitui apreciação de risco NR-12, AET NR-17 ou projeto assinado.
