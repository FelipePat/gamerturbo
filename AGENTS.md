# AGENTS.md — Gamer Turbo BR (núcleo do canal)

## Contexto
Este repositório é o **núcleo de conhecimento** do canal dark/faceless **Gamer Turbo BR** (`@gamerturbo-br`, https://www.youtube.com/@gamerturbo-br).
Nicho: **tecnologia e mundo automotivo** com foco em engenharia reversa de falhas, post-mortems, "como funciona / por que deu errado".
Idioma padrão: **PT-BR**. Faceless (sem aparecer).

## Decisões do canal (base)
- **Formato:** long-form faceless **8–10 min** (principal) + **Shorts** derivados (3–5/semana) como topo de funil. Priorizar watch hours/retencão.
- **Pilares:** (1) post-mortems automotivos/engenharia, (2) bugs/falhas tech-software com impacto real, (3) explicações "como funciona / por que falhou" (ADAS, turbo, bateria, IA em carros, segurança digital).
- **Monetização:** meta março/2027 como tração/base (realista: tier 500 + consistência; AdSense completo depende de 1k subs + 4k/8k watch hours ou 10M/20M views Shorts conforme regra vigente). Não apostar em repost cru.
- **Produção:** custo zero. TTS `edge-tts` (PT-BR), legendas `faster-whisper` (local), edição CapCut/DaVinci, render/normalização FFmpeg, diagramas próprios (matplotlib/Inkscape/GIMP).
- **Regra de ouro:** conteúdo original/transformativo. **Nunca** repostar cortes crus de terceiros. Usar apenas assets com licença (Pexels/Pixabay/Mixkit/Coverr/Wikimedia/NASA/YouTube Audio Library/Freesound CC0) e registrar fonte/licença.

## Roteamento obrigatório de skills (Opção B)
Antes de responder, identifique o tipo de tarefa e carregue a skill correspondente:

- **Pesquisa / fontes / evidências / timeline / transcripts / concorrentes** -> `@dark-channel-research`
- **Roteiro / hook / narração / blocos B01..Bn / retenção / localização EN-ES** -> `@dark-channel-script`
- **Título / thumbnail / descrição / tags / capítulos / SEO / pacote de publicação** -> `@dark-channel-seo`
- **Python / automação / ElevenLabs / Whisper / FFmpeg / diagramas / pipeline** -> `@dark-channel-pipeline`
- **Estratégia geral / planejamento ponta-a-ponta / pedido misto** -> `@dark-channel-studio`

Se o pedido envolver mais de uma área, comece por `@dark-channel-studio` e use as skills especializadas conforme a etapa.

## Regras padrão do canal
- Rigor técnico: não inventar dados/datas/números/causas; marcar `NÃO CONFIRMADO` quando faltar evidência.
- Promessa honesta: título/thumbnail/roteiro devem entregar o que prometem (zero clickbait enganoso).
- Compliance: respeitar direitos autorais/licenças/fair use; registrar fonte/licença de assets em `fontes.md`.
- Segurança: nunca expor chaves; usar `.env` (fora do git).
- Idioma: PT-BR padrão; estruturar para adaptação EN/ES quando solicitado.
- Formato preferido: tabela de evidências + roteiro em blocos `B01..Bn` + pacote de publicação.

## Estrutura do repositório
- `_templates/` — modelos reutilizáveis (brief, roteiro, descrição, checklist).
- `projetos/` — um vídeo por pasta (`AAAA-MM-DD_slug/`).
- `docs/` — estratégia, métricas, decisões e conhecimento do canal.
- `_assets/` — assets fixos do canal (logo, fontes, trilhas/sfx com licença).
- `tools/` — scripts de automação do pipeline.

## Fluxo de produção (resumo)
1. Brief + pesquisa + tabela de evidências (`input/`).
2. Roteiro em blocos B01..Bn com `[VISUAL]` e fonte por bloco.
3. TTS por bloco (`edge-tts`) -> concat + loudnorm (FFmpeg).
4. Legenda (`faster-whisper`) -> SRT/VTT.
5. Montagem (CapCut/DaVinci) com assets licenciados + diagramas próprios.
6. Conferência (áudio/silêncio/duração/legenda) + checklist.
7. Pacote de publicação (título/thumb/descrição/capítulos/tags) -> publicar.
