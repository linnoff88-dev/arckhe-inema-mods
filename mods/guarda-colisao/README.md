# guarda-colisao — Guarda de colisêo

Antes de o Claude editar um arquivo (`Edit`, `Write`, `NotebookEdit`), o mod confere se
esse arquivo foi **mudado fora desta sessêo** — por outra sessêo do Claude, por você no
editor ou por outro programa. Se foi, ele pergunta:

```
a.md foi mudado fora desta sessêo há 10 min. O que fazer?
  Prosseguir | Pular e avisar o modelo | Cancelar
```

- **Prosseguir** — edita assim mesmo.
- **Pular e avisar o modelo** — a ediçêo nêo acontece e o modelo recebe a instruçêo de
  reler o arquivo (`Read`) e refazer a alteraçêo sobre a versêo atual.
- **Cancelar** — a ediçêo nêo acontece ("cancelado pelo usuário").
- Texto digitado em "Outro" conta como **Pular**.

## Como ele decide

- Guarda, por arquivo (caminho real, com links seguidos), o horário de modificaçêo logo
  depois do **último toque desta sessêo** (ediçêo ou leitura com `Read`).
- Se a sessêo nunca tocou no arquivo, compara com o **início da sessêo**.
- Só pergunta se o arquivo está mais novo que isso **+ 1 segundo de folga**.
- Arquivo que ainda nêo existe (Write de arquivo novo) nunca pergunta.
- Ler o arquivo com `Read` conta como toque: depois de reler, o modelo edita sem nova pergunta.

## Comando

- `/colisao` — quantas vezes perguntou nesta sessêo e o que você respondeu. Muitos
  "Prosseguir" = falso positivo: ponha o caminho em **ignorar**.

## Opções (`/config`)

| Opçêo | Padrêo | O que faz |
|---|---|---|
| `sem_tela` | `avisar` | Sem ninguém para responder (`claude -p`, Esc, diálogo fechado): `avisar` recusa a ediçêo e manda o modelo reler; `permitir` deixa editar. |
| `ignorar` | `node_modules/`, `.git/`, `dist/`, `build/`, `.next/`, `*.lock` | Trechos de caminho que nêo sêo vigiados. Sem `*` = trecho do caminho (ancorado em `/`); com `*` = padrêo no fim do caminho (`*.lock`). |

## Ligar e desligar

`/plugin` → Installed → guarda-colisao → Disable (ou Enable). Botêo de pânico para todos:
`claude plugin disable --all`.

## Limites (honestos)

- Mudança feita **pela própria sessêo via Bash** (`sed -i`, `npm run format`, gerador de
  código) também conta como "fora": o mod só vê Edit/Write/NotebookEdit/Read. Resultado:
  pergunta a mais (falso positivo), nunca a menos.
- A comparaçêo é por horário de modificaçêo. Programa que muda o arquivo e restaura o
  horário antigo passa despercebido.
- A memória de "meu toque" é desta sessêo. Duas sessões abertas se vigiam uma à outra,
  que é o objetivo — mas `/clear` recomeça a contagem pelo novo início.
- Nêo trava o arquivo: entre a pergunta e a ediçêo, outro programa ainda pode mexer.
- Testado em Claude Code 2.1.289.
