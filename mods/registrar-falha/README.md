# registrar-falha

Ajuda a manter o changelog de falhas (`FALHAS.md`, uma linha por falha). Quando comandos do
terminal (Bash) dêo erro **2 vezes ou mais no mesmo pedido**, aparece uma faixa acima do prompt:

```
[!] 2 comando(s) falharam neste turno. [registrar falha no FALHAS.md] [dispensar]
```

O botêo **escreve no prompt** (nêo envia) o pedido:

```
Registre no FALHAS.md uma linha: | 2026-10-05 | <o que quebrou> | <menor correçêo> | prompt | infra | — sobre: npm test
```

Você completa ou ajusta e envia; quem escreve no arquivo é o Claude. O mod nunca envia nada
sozinho nem mexe no `FALHAS.md`.

## Como usar

| Açêo | O que faz |
|---|---|
| botêo `registrar falha no FALHAS.md` (tecla `r` com a faixa em foco) | Escreve o pedido no prompt (no fim do que já estiver digitado). |
| botêo `dispensar` (tecla `d`) | Esconde a faixa até o próximo pedido. |
| `/falha` | Abre a faixa na mêo, mesmo sem erro, e mostra o pedido que o botêo escreve. |

A contagem zera a cada pedido novo seu.

## Opções (`/config`)

- **erros_minimos** (padrêo 2): quantos comandos com erro no mesmo pedido fazem a faixa aparecer.

## Limites

- Conta só o Bash. Erros de outras ferramentas (Edit que nêo achou o texto etc.) nêo contam.
- **Comando que você recusou** no diálogo de permissêo (ou que uma regra de permissêo
  bloqueou) também conta como erro: o Claude Code entrega a recusa ao mod do mesmo jeito
  que um erro.
- O "sobre" é o **primeiro** comando que falhou no pedido, 1ª linha, até 80 letras.
- A data segue o fuso da máquina.
- Testado com o kit de testes do Claude Code 2.1.289 (terminal e desktop).
