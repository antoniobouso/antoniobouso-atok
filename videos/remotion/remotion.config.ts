// See all configuration options: https://remotion.dev/docs/config
// Each option also is available as a CLI flag: https://remotion.dev/docs/cli

// Note: When using the Node.JS APIs, the config file doesn't apply. Instead, pass options directly to the APIs

import { Config } from "@remotion/cli/config";

Config.setRspack(true);
Config.setVideoImageFormat("jpeg");
Config.setOverwriteOutput(true);

// En la nube de Claude Code no se puede descargar el navegador de Remotion:
// se usa el Chromium que ya viene instalado. En tu ordenador esto no hace nada.
import { existsSync } from "node:fs";
const navegadorLocal =
  process.env.REMOTION_BROWSER_EXECUTABLE ??
  "/opt/pw-browsers/chromium_headless_shell";
if (existsSync(navegadorLocal)) {
  Config.setBrowserExecutable(navegadorLocal);
}
