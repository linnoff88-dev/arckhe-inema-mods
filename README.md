ï»¿# ARCKHÉ-mods ê¢â¬â Kit ARCKHÉ de mods do Claude Code

<div align="center">
  <img src="capa/logo.svg" alt="Arckhé AI" height="48" />
  <p><strong>Arckhé AI</strong></p>
</div>


**ê°Å¸â¡Â§ê°Å¸â¡Â· [PortuguêÂªs](README.md) êÂ· ê°Å¸â¡Âºê°Å¸â¡Â¸ [English](README.en.md) êÂ· ê°Å¸â¡Âªê°Å¸â¡Â¸ [EspaêÂ±ol](README.es.md)**

[![ARCKHÉ-mods ê¢â¬â Kit ARCKHÉ de mods do Claude Code](guia/assets/banner.jpg)](https://linnoff88-dev.github.io/arckhe-/guia/)

## ê°Å¸ââ Guia de uso

Guia completo (landing + passo a passo): **https://linnoff88-dev.github.io/arckhe-/guia/**

**18 mods prontos, em portuguêÂªs**, para o Claude Code: proteêÂ§êÂµes contra estrago, um painel do contexto, recibo do que foi criado e outros. Cada mod êÂ© um acessêÂ³rio: vocêÂª liga, usa e desliga quando quiser, sem mexer no motor.

> **Mod** êÂ© um pedaêÂ§o de cêÂ³digo que entra no meio do que o Claude Code faz: mostra coisas na tela (faixa, painel, aviso), pergunta antes de uma aêÂ§êÂ£o perigosa ou troca a aêÂ§êÂ£o por outra mais segura. NêÂ£o gasta crêÂ©dito: nenhum mod deste kit chama o modelo, a internet ou serviêÂ§o pago.

Testado no **Claude Code 2.1.289** (terminal e app desktop). A API de mods ainda estêÂ¡ em teste ("early access") e pode mudar entre versêÂµes. Veja [Quando o Claude Code atualizar](#quando-o-claude-code-atualizar).

## Instalar (2 comandos)

```bash
claude plugin marketplace add linnoff88-dev/ARCKHÉ-mods
claude plugin install freio-de-mao@ARCKHÉ-mods
```

Troque `freio-de-mao` pelo mod que quiser (tabela abaixo). Depois abra uma sessêÂ£o nova ou digite `/reload-plugins`.

- SêÂ³ neste projeto: acrescente `--scope project`.
- Ver o que um mod faz antes de instalar: `claude plugin details freio-de-mao@ARCKHÉ-mods`, ou leia `mods/freio-de-mao/hooks/register.tsx`.
- Ajustar opêÂ§êÂµes (limiares, listas): `/config` dentro do Claude Code.

## Os 18 mods

### ProteêÂ§êÂ£o

| Mod | O que faz | Comando |
|---|---|---|
| [freio-de-mao](mods/freio-de-mao) | Antes de `rm -rf`, `git reset --hard`, `push --force` e parecidos, mede o estrago **sem apagar** (quantos arquivos, tamanho) e pergunta: Cancelar / Lixeira / Backup e prosseguir / Prosseguir | `/freio` |
| [guarda-colisao](mods/guarda-colisao) | Antes de editar um arquivo que **outra sessêÂ£o** mudou, pergunta se pode | `/colisao` |
| [vigia-api](mods/vigia-api) | Pergunta antes de usar serviêÂ§o pago (geraêÂ§êÂ£o de imagem/vêÂ­deo, APIs), com autorizaêÂ§êÂ£o por 1 hora | `/vigia` |
| [modo-gravacao](mods/modo-gravacao) | Para gravar vêÂ­deo/live: esconde na tela e-mails, chaves, valores, CPF, telefones | `/gravar on` |
| [faixa-publicacao](mods/faixa-publicacao) | Depois de `git push`, avisa onde foi publicado e que o deploy êÂ© automêÂ¡tico | ê¢â¬â |

### Contexto e sessêÂ£o

| Mod | O que faz | Comando |
|---|---|---|
| [clima-contexto](mods/clima-contexto) | Faixa com o "tempo" do contexto (limpo, nublado, chuva, tempestade), limites de uso, botêÂµes [compactar] e [handoff] | `/contexto` |
| [linha-do-tempo](mods/linha-do-tempo) | Painel turno a turno: modelo, ferramentas, tokens, duraêÂ§êÂ£o | `/timeline` |
| [roteador-subagente](mods/roteador-subagente) | Faz os subagentes rodarem num modelo menor (poupa a cota) | `/router on` |
| [painel-longrun](mods/painel-longrun) | Acompanha uma execuêÂ§êÂ£o longa: objetivo, tempo, checklist com % | `/longrun` |

### Produtividade

| Mod | O que faz | Comando |
|---|---|---|
| [recibo-sessao](mods/recibo-sessao) | "O que o Claude criou?" ê¢â¬â lista de arquivos criados/editados, com [abrir pasta] | `/recibo` |
| [proximos-passos](mods/proximos-passos) | Transforma a lista de prêÂ³ximos passos da resposta em botêÂµes | `/proximos` |
| [marcador-sessao](mods/marcador-sessao) | Marca um ponto da conversa com resumo, para retomar depois | `/marcar <nome>` |
| [replay-edicoes](mods/replay-edicoes) | Reproduz as ediêÂ§êÂµes da sessêÂ£o passo a passo, com diff | `/replay` |
| [registrar-falha](mods/registrar-falha) | Depois de erros seguidos, oferece registrar a falha no FALHAS.md | `/falha` |

### Aprender e visual

| Mod | O que faz | Comando |
|---|---|---|
| [tradutor-acoes](mods/tradutor-acoes) | Explica em portuguêÂªs simples cada aêÂ§êÂ£o ("Editando arquivo X"), sem esconder o comando real | `/tradutor` |
| [mapa-calor](mods/mapa-calor) | Mapa das pastas do projeto por quantidade/tamanho | `/mapa` |
| [tema-ARCKHÉ](mods/tema-ARCKHÉ) | RodapêÂ© com marca, projeto e hora, para lives | `/tema on` |
| [bichinho](mods/bichinho) | Um bichinho que "come" os arquivos lidos (sêÂ³ por diversêÂ£o) | `/bichinho on` |

Cada pasta tem um README com comandos, opêÂ§êÂµes e **limites honestos** do mod.

## BotêÂ£o de pêÂ¢nico

```bash
bash scripts/mods-off.sh            # desliga todos os plugins
bash scripts/mods-off.sh --ARCKHÉ    # remove sêÂ³ os mods deste kit
bash scripts/mods-doctor.sh         # diz quais mods a sua versêÂ£o ainda aceita
```

## Crie o seu prêÂ³prio mod

O melhor mod êÂ© o feito para o seu jeito de trabalhar. Prompts prontos para copiar e colar em [prompts/](prompts):

0. [Me entreviste e diga quais mods ligar](prompts/00-descubra-seu-mod.md): atêÂ© 8 perguntas, nota para cada mod (deste kit e de outros) e o seu top 3 com o primeiro passo.
1. [Descubra os 5 mods que vocêÂª precisa](prompts/01-auditoria-sugira-5-mods.md): o Claude lêÂª suas êÂºltimas sessêÂµes e sugere.
2. [Crie a "previsêÂ£o do contexto"](prompts/02-criar-mod-previsao-do-contexto.md).
3. [Crie o "freio de mêÂ£o"](prompts/03-criar-mod-freio-de-mao.md).

Para criar: digite `/plugin-authoring` no Claude Code e descreva o mod em portuguêÂªs.

## SeguranêÂ§a: leia antes de instalar mods de terceiros

Um mod roda com o seu usuêÂ¡rio: pode ler arquivos, rodar comandos e acessar a internet. Instale sêÂ³ de fontes em que vocêÂª confia e leia o `hooks/register.tsx`. Neste kit:

- nenhum mod chama o modelo, a internet ou serviêÂ§o pago;
- os mods de proteêÂ§êÂ£o **reduzem o risco, nêÂ£o garantem**: a lista de comandos perigosos nunca êÂ© completa, e o modo gravaêÂ§êÂ£o nêÂ£o esconde tudo (veja o README de cada um);
- quando vocêÂª nêÂ£o estêÂ¡ na tela (`claude -p`), os mods de proteêÂ§êÂ£o **negam** em vez de deixar passar.

## Para quem desenvolve

```bash
scripts/checar-mod.sh mods/<nome>    # claude plugin validate + tsc + claude plugin test
scripts/checar-mod.sh                # todos
python3 scripts/gerar-marketplace.py
```

Regras e pegadinhas da API, aprendidas na prêÂ¡tica: [docs/COMO-FAZER-UM-MOD.md](docs/COMO-FAZER-UM-MOD.md).

### Quando o Claude Code atualizar

Rode `bash scripts/mods-doctor.sh`. Se um mod quebrar, desligue com `claude plugin disable <nome>@ARCKHÉ-mods` e veja se o kit tem versêÂ£o nova (`claude plugin marketplace update ARCKHÉ-mods`).

---

Feito pelo [ARCKHÉ AI](https://ARCKHÉ AI): conteêÂºdo aberto e gratuito sobre IA.

---

<div align="center">
  <img src="capa/logo.svg" alt="Arckhé AI" height="32" />
  <p><strong>Arckhé AI</strong></p>
</div>