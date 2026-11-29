#!/bin/bash
# Enlaza los agentes de este repositorio en ~/.claude/agents/ (Mac/Linux).
# Usa enlaces simbólicos: con "git pull" quedan actualizados sin reinstalar.
set -e
REPO="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude/agents"
mkdir -p "$DEST"
for f in "$REPO"/agents/*.md; do
  nombre="$(basename "$f")"
  if [ -e "$DEST/$nombre" ] && [ ! -L "$DEST/$nombre" ]; then
    mv "$DEST/$nombre" "$DEST/$nombre.copia-$(date +%Y%m%d%H%M%S)"
    echo "Copia de seguridad del $nombre anterior hecha."
  fi
  ln -sfn "$f" "$DEST/$nombre"
  echo "Instalado: $nombre"
done
echo "Listo. Reinicia Claude Code o abre /agents para verlos."
