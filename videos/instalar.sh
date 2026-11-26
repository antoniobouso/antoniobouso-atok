#!/usr/bin/env bash
# Instala las dependencias de las herramientas de vídeo de ATOK.
# Las skills ya están guardadas en .claude/skills/; esto instala lo que no se guarda en git
# (node_modules y el entorno de Python para la transcripción).
# Se puede ejecutar todas las veces que haga falta: bash videos/instalar.sh
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "==> Remotion (videos/remotion)"
(cd "$RAIZ/videos/remotion" && npm ci --no-audit --no-fund --loglevel=error)

echo "==> Claude Shorts: renderizador de subtítulos (.claude/skills/shorts/remotion)"
(cd "$RAIZ/.claude/skills/shorts/remotion" && npm ci --no-audit --no-fund --loglevel=error)

echo "==> Claude Shorts: transcripción (Python en ~/.shorts-skill)"
VENV="$HOME/.shorts-skill"
[ -x "$VENV/bin/python" ] || python3 -m venv "$VENV"
"$VENV/bin/pip" install --quiet --disable-pip-version-check \
  faster-whisper mediapipe numpy opencv-python-headless "av<19"  # av 19 rompe faster-whisper 1.2

echo "==> HyperFrames (deja el programa listo en la caché de npx)"
npx --yes hyperframes@0.9.99 --version >/dev/null

echo "==> FFmpeg"
command -v ffmpeg >/dev/null && ffmpeg -version | head -1 || echo "FALTA ffmpeg: instálalo (sudo apt install ffmpeg / brew install ffmpeg)"

echo "Listo."
