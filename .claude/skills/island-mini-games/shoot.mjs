// usage: node shoot.cjs <mathematics dir> <island> <outDir> — phone screenshot of each game's first round, then contact sheets.
/* global process, console, window, document */
import fs from "node:fs";
import path from "node:path";

import { chromium } from "playwright";

const [maths, island, out] = process.argv.slice(2);
const root = path.resolve(maths, "islands", island, "activities");
{
  fs.mkdirSync(out, { recursive: true });
  const browser = await chromium.launch(), page = await browser.newPage({ viewport: { width: 390, height: 760 } }), shots = [];
  for (const id of fs.readdirSync(root)) {
    if (!fs.existsSync(path.join(root, id, "game.html"))) continue;
    const errors = [], onError = (e) => errors.push(e.message);
    page.on("pageerror", onError);
    await page.goto("file:///" + path.join(root, id, "game.html").replace(/\\/g, "/"));
    await page.evaluate(() => window.postMessage({ v: 1, type: "init", lang: "fr", seed: 7, tier: 3, reducedMotion: false, sound: false }, "*"));
    await page.click("button.primary", { force: true });
    await page.waitForTimeout(150);
    const size = await page.evaluate(() => [document.documentElement.scrollWidth, document.documentElement.scrollHeight]);
    await page.screenshot({ path: path.join(out, id + ".png"), fullPage: true });
    page.off("pageerror", onError);
    shots.push(id);
    console.log(id, "width", size[0], "height", size[1], errors[0] ?? "");
  }
  await page.setViewportSize({ width: 1600, height: 600 });
  for (let i = 0; i < shots.length; i += 12) {
    const figures = shots.slice(i, i + 12).map((id) => `<figure style="margin:4px;width:256px;display:inline-block;vertical-align:top;font:11px sans-serif">${id}<br><img style="width:256px" src="data:image/png;base64,${fs.readFileSync(path.join(out, id + ".png")).toString("base64")}"></figure>`);
    await page.setContent(`<body style="margin:0">${figures.join("")}</body>`);
    await page.screenshot({ path: path.join(out, `sheet${i / 12}.png`), fullPage: true });
  }
  await browser.close();
}
