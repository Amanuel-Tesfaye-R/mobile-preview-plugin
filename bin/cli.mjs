#!/usr/bin/env node
import { cpSync, existsSync, mkdirSync, rmSync } from "node:fs";
import { homedir } from "node:os";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = dirname(fileURLToPath(import.meta.url));
const pkgRoot = resolve(__dirname, "..");
const args = process.argv.slice(2);

if (args.includes("--help") || args.includes("-h")) {
  console.log(`
antigravity-mobile-preview — Install the Mobile Preview side-pane plugin

Usage:
  npx antigravity-mobile-preview           Install or update the plugin
  npx antigravity-mobile-preview --remove  Uninstall the plugin
  npx antigravity-mobile-preview --path    Print target installation path
`);
  process.exit(0);
}

const pluginsDir = join(homedir(), ".gemini", "config", "plugins");
const targetDir = join(pluginsDir, "mobile-preview");

if (args.includes("--path")) {
  console.log(targetDir);
  process.exit(0);
}

if (args.includes("--remove") || args.includes("--uninstall")) {
  if (existsSync(targetDir)) {
    rmSync(targetDir, { recursive: true, force: true });
    console.log(`Removed Mobile Preview plugin from ${targetDir}`);
  } else {
    console.log("Mobile Preview plugin is not installed.");
  }
  process.exit(0);
}

mkdirSync(targetDir, { recursive: true });

const copyTargets = [
  "plugin.json",
  "sidecars",
  "skills",
  "assets",
  "llms.txt",
  "AGENTS.md",
  "README.md",
  "LICENSE",
];

for (const item of copyTargets) {
  const src = join(pkgRoot, item);
  if (existsSync(src)) {
    cpSync(src, join(targetDir, item), { recursive: true, force: true });
  }
}

console.log(`
Mobile Preview plugin installed successfully!
Location: ${targetDir}

Next steps:
  1. Open Customizations -> Plugins in the Antigravity desktop app
  2. Toggle "mobile-preview" ON
  3. Open Mobile Preview from the side pane
`);
