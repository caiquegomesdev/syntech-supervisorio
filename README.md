# Syntech · Gestão de produção, serviços e segurança

Plataforma da TW Automação para acompanhar Ordens de Produção e de Serviço (montagem de quadros, manutenção e outros serviços), máquinas e segurança (NR-12), equipe e redesenho de ambientes com IA (Syntech Studio), integrada ao Sankhya ERP.

**Demo online:** abra o `index.html` publicado no GitHub Pages. Todos os dados da demo são fictícios.

## Acesso à demo

A tela inicial mostra 25 usuários: o administrador Caíque Gomes, os gestores Julia, João, Bruno, Bianca e Felipe e 19 colaboradores fictícios. Toque no nome e entre com o usuário sugerido e a senha **1234**.

- **Administrador** (Caíque Gomes, usuário `caique.gomes`) acessa também Equipe, Integrações e Fonte de dados.
- **Gestores** abrem a visão completa e podem personalizar.
- **Equipe** vê apenas as OPs e OS atribuídas a si.

## O que tem

- **Máquinas (NR-12)**: cada ordem mostra as máquinas vinculadas por tag. O operador toca na tag e informa se a máquina está sem condições de uso, marcando os itens de segurança encontrados. A gestão vê o alerta, o histórico e libera a máquina depois do reparo.
- **Relatório Excel** (.xlsx) com ocorrências de máquinas, situação das máquinas, situação das ordens e peças por ordem, para documentação.
- **Registrar ordens**: gestores registram Ordens de Produção e de Serviço de montagem de quadros, manutenção corretiva/preventiva, instalação e outros serviços, com responsável, prazo, máquinas e peças pelo código do catálogo.
- **Catálogo de peças**: códigos usados na compra e no reparo, importados colando de uma planilha.

- **Informar situação**: colaboradores e gestores registram como está cada Ordem de Produção ou de Serviço (em andamento, parado por falta de material, aguardando cliente, com problema, pronto para entrega), com observação. O gestor vê a última situação na visão Andamento e o histórico no detalhe. Na demo isso fica salvo no navegador.
- **Integrações** (somente administrador): Sankhya como componente interno ou via API Gateway, Produttivo, webhook de avisos e API REST genérica, com teste de conexão.
- **Textos por extenso**: Ordem de Produção, Ordem de Serviço, nota fiscal de matéria-prima e de produto acabado, sem siglas.

- **Tela inicial com login**: cada pessoa toca no próprio nome, informa usuário e senha e vê só as OPs e OS atribuídas a ela, separadas em Atrasadas, Para hoje e Próximas.
- **Visão gestor**
  - **Andamento**: uma linha por OP com a sequência Abertura → Orçamento → Solicitação → NF MP → NF PA → OS, tempo de cada passo e prazo.
  - **Calendário** com o prazo das OPs e a previsão das OS.
  - **Planejado x realizado** e "O quê / Onde / Quem / Quando" no detalhe de cada OP.
  - Indicadores **Para hoje** e **Sem responsável**, com aviso de OPs aguardando planejamento.
  - **Kanban** por etapa, **Painel** com indicadores e tempo médio por processo, **Grade** com colunas configuráveis.
  - Atribuição de responsável (individual ou em lote).
- **Tela cheia** para TV da linha, alternando entre as etapas.
- **Cores por situação**: laranja em andamento, amarelo atenção, vermelho crítico, verde concluído.
- Personalização completa (tema, etapas, cartões, alertas, equipe) salva no navegador.

## Syntech Studio (`layout.html`)

Redesenho fotorrealista de ambientes industriais com IA (Google Gemini), no estilo Interior AI / RoomFlip: envie a foto do ambiente, escolha o tipo de espaço (bancada, almoxarifado, estoque, área de testes, galpão, oficina, expedição, escritório), os objetivos (NR-12, NR-17, 5S, NR-11, NR-26, NR-23, NR-10, fluxo enxuto), o nível de mudança (leve, médio, completo) e o acabamento. A IA devolve a proposta no mesmo ângulo da foto, com comparador antes/depois, até 3 variações, lista do que mudou, download (proposta ou antes e depois lado a lado) e histórico salvo no navegador.

A chave do Gemini fica num Cloudflare Worker (pasta `worker/`), nunca no site. Passo a passo em [`worker/README.md`](worker/README.md). Sem Worker configurado, o modo simulação permite testar a tela.

Visualização conceitual: não substitui apreciação de risco (NR-12), análise ergonômica (NR-17) nem projeto de profissional habilitado.

## Estrutura

| Arquivo | Uso |
|---|---|
| `layout.html` | Syntech Studio: redesenho de ambientes com IA |
| `worker/` | Cloudflare Worker que guarda a chave do Gemini (deploy com wrangler) |
| `index.html` | Demo standalone (dados fictícios), publicada no GitHub Pages |
| `dashSupervisorioOP.jsp` | Componente para publicar como dashboard HTML5/JSP no Sankhya |
| `syntech_logo.svg` | Logo Syntech |

## Publicar no Sankhya

1. Crie o componente de BI com `dashSupervisorioOP.jsp`.
2. Na primeira abertura, o assistente em **Personalizar > Fonte de dados** localiza as tabelas (OP, itens e OS) pelo dicionário de dados (TDDTAB/TDDCAM) e mapeia os campos pela descrição.
3. Confira o mapeamento e salve.

O componente é **somente leitura** por padrão. A gravação do responsável da OP fica desligada e deve ser validada em poucas OPs antes de usar.

## Tecnologia

HTML, CSS e JavaScript puros em um único arquivo, sem dependências externas. Consultas Oracle via `executeQuery` do Sankhya, em fila serializada e paginadas em blocos de 1000 registros.
