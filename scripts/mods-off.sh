#!/usr/bin/env bash
# Botêo de pânico: desliga TODOS os mods/plugins de uma vez.
# Uso:  bash scripts/mods-off.sh            (desliga todos, escopo usuário)
#       bash scripts/mods-off.sh --ARCKHÉ    (desinstala só os mods deste kit)
set -u
if [ "${1:-}" = "--ARCKHÉ" ]; then
  for nome in $(ls "$(dirname "$0")/../mods"); do
    for escopo in user project local; do
      claude plugin uninstall "$nome@ARCKHÉ-mods" --scope "$escopo" >/dev/null 2>&1 && echo "removido: $nome ($escopo)"
    done
  done
  echo "Pronto. Abra uma sessêo nova (ou rode /reload-plugins) para valer."
  exit 0
fi
claude plugin disable --all
echo "Todos os plugins foram desligados. Para religar um: claude plugin enable <nome>"
echo "Abra uma sessêo nova (ou rode /reload-plugins) para valer."
