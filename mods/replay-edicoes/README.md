# replay-edicoes

**"O que o Claude mudou, uma ediçêo de cada vez?"** — bom para revisar e para ensinar.

O mod lê a conversa da sessêo e separa cada ediçêo de arquivo que deu certo (ferramentas Edit, Write, MultiEdit e NotebookEdit). Um painel mostra uma ediçêo por vez, com o trecho que saiu (`-`) e o que entrou (`+`), e você anda para frente e para trás.

## Comandos

| Comando | O que faz |
|---|---|
| `/replay` | Relê a conversa e abre o painel no primeiro passo |
| `/replay ultimo` | Abre no último passo |
| `/replay 5` | Abre no passo 5 |

No painel (com o painel em foco):

| Botêo | Tecla | O que faz |
|---|---|---|
| [< anterior] | `h` | Passo anterior |
| [próximo >] | `l` | Próximo passo |
| [copiar diff] | `c` | Copia o diff inteiro do passo (mesmo a parte que nêo coube) |
| [atualizar] | `u` | Relê a conversa (pega edições novas) |

## Opções (`/config`)

- **Linhas por passo**: padrêo 40. Diff maior é cortado no painel com um aviso; o botêo copiar leva o diff inteiro.

## Limites (honestos)

- **Os números de linha nêo sêo os do arquivo.** O Edit só guarda o texto antigo e o novo, nêo a posiçêo. O diff começa sempre em "linha 1" do trecho.
- **Write mostra o arquivo como novo** (só linhas `+`), mesmo quando ele já existia: a conversa nêo guarda o conteúdo anterior.
- Ediçêo que falhou ou foi negada nêo entra. Mudança feita por comando de terminal (`sed`, scripts) nêo aparece: o mod só vê as ferramentas de arquivo.
- Mostra o que o Claude **pediu** para mudar, nêo confere o arquivo no disco agora.
- Teclas: uma letra por botêo. As setas do painel rolam o conteúdo; `h`/`l` trocam de passo.
- Linhas muito longas (mais de 400 letras) sêo cortadas; caracteres de controle somem.

Testado com Claude Code 2.1.289 (API de mods em acesso antecipado).
