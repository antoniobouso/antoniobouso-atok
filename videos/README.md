# Vídeos de ATOK con Claude Code

Herramientas para que Claude edite y cree vídeos (TikTok, Reels, Shorts) a partir de lo que le pidas.
Las skills están en `.claude/skills/` y Claude las usa solo cuando hacen falta.

| Herramienta | Para qué sirve | Dónde está |
|---|---|---|
| **Remotion** (14 skills `remotion-*`) | Animaciones hechas con código (React → MP4): textos, logos, contadores, maquetas de móvil | `videos/remotion/` |
| **HyperFrames** (9 skills: `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `media-use`, `reverse-any-video`, `style-sampling`, `figma`, `slideshow`, `remotion-to-hyperframes`) | Animaciones hechas con HTML → MP4, unos 450 bloques listos (títulos, transiciones, subtítulos, gráficos) | `videos/hyperframes/` |
| **ffmpeg-skill** | Editar vídeo grabado: cortar, unir, quitar silencios, subtítulos, formato vertical, volumen, exportar para cada red | `.claude/skills/ffmpeg-skill/` |
| **Claude Shorts** (`/shorts`) | Sacar clips cortos de un vídeo largo, con subtítulos animados palabra por palabra | `.claude/skills/shorts/` |
| **OpenMontage** (más de 140 skills propias) | Estudio de producción completo: guion, voz, imágenes, montaje y render. Se usa trabajando dentro de `videos/OpenMontage` | `videos/OpenMontage/` (no está en git, ver abajo) |
| **Higgsfield** | Generar imágenes y clips con IA | Conector de Claude (no se instala) |

## Cómo pedir un vídeo

Sube tu vídeo o tus fotos a la conversación y escribe lo que quieres, por ejemplo:

- "Hacé un vídeo vertical de 15 segundos presentando la camiseta nueva, estilo oscuro con brillos."
- "Cortá este vídeo mío, sacale los silencios y ponele subtítulos grandes."
- "Sacame 3 clips para TikTok de este vídeo largo." (usa `/shorts`)

Los vídeos terminados se guardan en `videos/renders/` (no se suben a git).

## Instalar las dependencias

En la nube de Claude Code se instalan solas al empezar cada sesión. En tu ordenador (necesitas Node 22+, Python 3.10+ y FFmpeg):

```bash
bash videos/instalar.sh
```

## Cambios hechos a las skills originales

- **Shorts**: también busca sus archivos en `.claude/skills/shorts` del repositorio (`SKILL.md`, "Pre-Flight"), y su
  renderizador (`remotion/render.mjs`) usa el Chromium ya instalado cuando existe.
- **Remotion** (`videos/remotion/remotion.config.ts`): usa el Chromium ya instalado cuando existe, porque la nube no permite
  descargar el de Remotion. En tu ordenador no cambia nada.
- La transcripción usa `av<19`: la versión 19 de PyAV no funciona con faster-whisper 1.2.

## Origen

- Remotion: <https://github.com/remotion-dev/skills>
- HyperFrames (HeyGen): <https://github.com/heygen-com/hyperframes>
- ffmpeg-skill: <https://github.com/kajisho5/ffmpeg-skill>
- Claude Shorts: <https://github.com/AgriciDaniel/claude-shorts>
- OpenMontage: <https://github.com/OpenMontageInc/OpenMontage>

## OpenMontage

Trae sus propias instrucciones (`videos/OpenMontage/CLAUDE.md`) y más de 140 skills, que solo se usan al trabajar dentro de
esa carpeta. Sus claves de servicios de pago van en `videos/OpenMontage/.env` (no se sube a git); sin claves usa herramientas
gratuitas.

No se instala solo en cada sesión: hay que pedírselo a Claude. `.claude/settings.json` permite sin preguntar solo estos dos
comandos, que lo descargan e instalan:

```bash
git clone -q --depth 1 https://github.com/OpenMontageInc/OpenMontage.git videos/OpenMontage
make -C videos/OpenMontage setup
```

Remotion es gratis para equipos de hasta 3 personas.
