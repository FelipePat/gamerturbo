# Dieselgate: o software que enganava o teste de emissões

Promessa (1 frase, honesta): Entender como um software na ECU de carros diesel da VW reconhecia o teste de laboratório e reduzia a poluição só ali — enquanto na rua o carro emitia muito mais NOx.
Público: entusiasta-técnico | Duração alvo: 8–10 min | Idioma: PT-BR | Tom: analítico

## Tabela de evidências (resumo — ver `fontes.md`)
| Claim | Tipo | Fonte | Confiança |
|---|---|---|---|
| Defeat device detectava teste e ativava controle total só no teste | fato | EPA (F1/F3) | Alta |
| ~590.000 veículos diesel 2009–2016 (EUA, escopo do caso civil) | fato | EPA (F1) | Alta |
| 2.0L: até 40x NOx acima do padrão na rua | fato | EPA (F1) | Alta |
| 3.0L: até 9x NOx acima do padrão | fato | EPA (F1) | Alta |
| NOV 18/09/2015 (2.0L); NOV 02/11/2015 (3.0L) | fato | EPA (F1) | Alta |
| WVU/ICCT (2014) mediu em estrada com PEMS; Jetta ~15–35x, Passat ~5–20x | fato (estudo) | ICCT/WVU (F4) | Alta |
| ~11 milhões de veículos no mundo (número reportado) | reportado | F5 (secundária) | Média |
| Lógica exata do código/variáveis específicas | parcial | F3/F5 | Média (linguagem cautelosa) |
| Responsabilidade individual além do admitido judicialmente | não detalhar | — | NÃO CONFIRMADO neste roteiro |

---

## B01 Hook (0:00-0:05)
**NARRAÇÃO:** Em laboratório, um carro diesel parecia limpo o suficiente para passar no teste. Mas na rua, o mesmo motor podia emitir muito mais óxido de nitrogênio do que o limite legal. A diferença não estava numa peça quebrada — estava no software.
**VISUAL:** [VISUAL: tela dividida "Laboratório = APROVADO" vs "Rua = NOx acima do limite"; animação simples de ponteiro/medidor]
**FONTE:** F1 (EPA descreve o comportamento do defeat device)

## B02 Contexto (0:05-0:45)
**NARRAÇÃO:** Esse caso ficou conhecido como Dieselgate. Envolveu veículos diesel do grupo Volkswagen — incluindo marcas como Volkswagen, Audi e Porsche — vendidos nos Estados Unidos em anos-modelo de 2009 a 2016. Segundo a EPA, a agência ambiental dos EUA, o caso envolveu cerca de 590 mil veículos diesel nesse mercado. No mundo, o número reportado foi muito maior, na casa dos milhões. Mas o ponto mais importante não é o tamanho do escândalo. É o mecanismo: como o carro "sabia" que estava sendo testado?
**VISUAL:** [VISUAL: mapa simples EUA + ícones de marcas VW/Audi/Porsche; texto na tela "EUA: ~590 mil (EPA, caso civil)"; nota pequena "Global: ~11 milhões (reportado)"]
**FONTE:** F1, F5

## B03 Promessa (0:45-1:00)
**NARRAÇÃO:** Neste vídeo, você vai entender três coisas: como funciona o teste de emissões, como o software identificava esse teste, e por que isso fazia o carro poluir mais na vida real. Tudo com base em documentos oficiais e no estudo que expôs o problema.
**VISUAL:** [VISUAL: 3 bullets na tela — "1) teste", "2) lógica do software", "3) consequência real"]
**FONTE:** N/A (promessa do vídeo)

## B04 O que é NOx e por que o diesel sofre com isso (1:00-2:00)
**NARRAÇÃO:** Motores diesel costumam ser eficientes no consumo, mas têm um desafio: controlar óxidos de nitrogênio, os NOx. NOx é um grupo de gases poluentes formados em combustão a alta temperatura. Quanto mais quente e eficiente a queima, maior a chance de gerar NOx. Ou seja, existe um trade-off clássico de engenharia: desempenho e eficiência de um lado, emissões de NOx do outro. Para cumprir limites legais, o carro precisa de um sistema de tratamento de gases — e esse sistema precisa funcionar não só no teste, mas também na rua.
**VISUAL:** [VISUAL: diagrama simples do motor diesel -> escape -> sistema de tratamento -> saída; balança "eficiência x NOx"; rótulo "NOx = óxidos de nitrogênio"]
**FONTE:** F1 (contexto do poluente NOx como foco do caso); princípios gerais de combustão diesel (apresentar como conceito técnico geral)

## B05 Como um teste de emissões funciona (2:00-3:00)
**NARRAÇÃO:** Em um teste de homologação, o carro não vai para a estrada. Ele roda em laboratório, seguindo um ciclo padronizado: velocidades definidas, acelerações definidas, duração definida, condições controladas. O objetivo é comparar veículos de forma justa. Mas isso cria uma brecha teórica: se o comportamento do teste é previsível, um software poderia reconhecê-lo. E foi exatamente essa brecha que virou o centro do caso.
**VISUAL:** [VISUAL: carro em dinamômetro (rolos) com gráfico de ciclo de velocidade ao lado; destaque "padrão previsível"]
**FONTE:** F1, F3 (EPA descreve que o software detectava condições de teste)

## B06 O mecanismo: o "modo teste" escondido na ECU (3:00-5:10)
**NARRAÇÃO:** A ECU, a central eletrônica do motor, controla injeção, ar, recirculação de gases e outros parâmetros. Segundo a EPA, certos veículos tinham um software que identificava quando o carro estava passando por teste de emissões. Quando reconhecia essas condições, o sistema ativava os controles de emissão de forma completa, deixando o carro dentro dos limites. 
Quando o carro voltava ao uso normal, os controles eram reduzidos. Na prática, o veículo se comportava como dois carros diferentes: um "aluno exemplar" no laboratório, e outro, mais sujo, na rua.
A EPA descreveu isso como "defeat device" — um dispositivo ou software que burla, desativa ou reduz a efetividade de um elemento de controle de emissões. Em português claro: um truque que faz o controle funcionar quando tem fiscal olhando.
Os números mostram a diferença. Para os motores 2.0 litros, a EPA informou que os veículos podiam emitir até 40 vezes mais NOx do que o padrão em operação normal. Para os 3.0 litros, a violação apontada chegou a até 9 vezes acima do limite.
**VISUAL:** [VISUAL: fluxograma simples "ECU lê sensores/condições -> TESTE? -> SIM: controle total de emissões / NÃO: controle reduzido"; ícone "40x (2.0L) / 9x (3.0L) — EPA"; evitar mostrar código inventado]
**FONTE:** F1 (definição de defeat device, 40x/9x, comportamento teste vs rua), F3

## B07 Como foi descoberto (5:10-6:30)
**NARRAÇÃO:** O caso não começou com uma confissão. Em 2013, o ICCT, um conselho internacional de transporte limpo, encomendou um estudo ao centro CAFEE da West Virginia University. A ideia era medir emissões de diesel em uso real nos Estados Unidos.
Os pesquisadores usaram um sistema portátil de medição de emissões, conhecido como PEMS, instalado no carro enquanto ele rodava de verdade na estrada. O resultado foi um alerta: dois carros Volkswagen — um Jetta e um Passat — apresentaram emissões de NOx muito acima do esperado fora do laboratório. O estudo reportou fatores de excesso na faixa de cerca de 15 a 35 vezes para o Jetta e 5 a 20 vezes para o Passat, dependendo da condição de condução. Isso acendeu a investigação de reguladores.
**VISUAL:** [VISUAL: carro com equipamento PEMS (caixa/sensores) + rota em estrada; gráfico de barras comparando "limite / laboratório / estrada (faixa)"; citar "ICCT/WVU CAFEE, 2014"]
**FONTE:** F4 (estudo WVU/ICCT), F1 (contexto da descoberta)

## B08 A resposta oficial e a escala (6:30-7:50)
**NARRAÇÃO:** Em 18 de setembro de 2015, a EPA emitiu uma Notificação de Violação para o grupo Volkswagen sobre os motores 2.0 litros. Em 2 de novembro de 2015, veio outra notificação, envolvendo motores 3.0 litros. A EPA também informou que, em 19 de novembro de 2015, a própria Volkswagen comunicou que o defeat device existia em todos os seus modelos diesel 3.0 litros nos EUA desde 2009.
Depois vieram as consequências legais: em janeiro de 2016, o Departamento de Justiça dos EUA entrou com ação; em junho e dezembro de 2016 saíram acordos parciais; e em 11 de janeiro de 2017 a empresa concordou em se declarar culpada em três acusações criminais, com multa criminal de 2,8 bilhões de dólares e mais 1,5 bilhão em resolução civil, segundo a cronologia da EPA.
**VISUAL:** [VISUAL: timeline vertical com datas-chave 2015-2017; selos "NOV", "DOJ", "Settlement", "Guilty plea"; destacar que valores são da cronologia oficial EPA]
**FONTE:** F1, F2

## B09 Lição de engenharia e fechamento (7:50-9:00)
**NARRAÇÃO:** A lição técnica do Dieselgate é simples e incômoda: um sistema complexo pode ser otimizado para passar no teste, e não para funcionar bem no mundo real. Quando o teste é previsível e a verificação acontece só em laboratório, abre espaço para esse tipo de trapaça.
Por isso, o caso virou um marco na discussão sobre testes de emissões em condições reais de uso e fiscalização mais robusta. No fim, a engenharia não falhou só no motor — falhou na governança: o que era medido, como era medido, e quem conferia.
Se você curte post-mortems de engenharia explicados com calma, sem sensacionalismo, vale se inscrever. E me diz nos comentários: qual outro caso técnico você quer ver destrinchado aqui no Gamer Turbo BR?
**VISUAL:** [VISUAL: comparação final "otimizado para o teste vs otimizado para a realidade"; checklist "medir no mundo real / auditoria / transparência"; tela final com CTA]
**FONTE:** F1 (contexto regulatório); conclusão analítica do roteiro (marcada como interpretação)

---

## Notas de produção
- **NÃO CONFIRMADO / evitar:** número global fechado único sem fonte primária; detalhes exatos de variáveis do código; acusações individuais além do admitido/registrado oficialmente; estimativa única de mortes por poluição sem estudo citado.
- **Sensível:** não usar imagens de vítimas; foco em mecanismo/engenharia.
- **Assets/licenças:** priorizar diagramas próprios (fluxograma ECU, timeline, gráfico comparativo). Imagens de carros: Wikimedia Commons (licença verificada por arquivo) ou material próprio. Logos: evitar uso decorativo; se usar, apenas contextual e conforme política de marca.
- **Shorts derivados (3):**
  1. B06 — "Como o software sabia que era teste?" (45–60s)
  2. B07 — "O teste de rua que expôs o Dieselgate" (45–60s)
  3. B08 — "A timeline do caso em 60 segundos" (60s)