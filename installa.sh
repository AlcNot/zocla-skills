#!/usr/bin/env bash
# Kit skill ZOCLA - macOS/Linux/cloud
#   Per tutti i progetti:        ./installa.sh -g
#   Solo nel sito di un cliente: dalla cartella del sito, /percorso/installa.sh
set -u
DIR="$(cd "$(dirname "$0")" && pwd)"
G="${1:-}"
grep -vE '^\s*(#|$)' "$DIR/skills.txt" | while read -r riga; do
  echo "==> $riga"
  eval "npx -y skills add $riga $G -a claude-code -y" || echo "!! non riuscita: $riga"
done
if command -v claude >/dev/null; then
  if [ "$G" = "-g" ]; then S=user; else S=project; fi
  claude mcp add playwright -s $S -- npx -y @playwright/mcp@latest || true
fi
echo "Fatto. Riapri Claude Code per caricare le skill."
