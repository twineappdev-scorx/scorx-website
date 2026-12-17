#!/usr/bin/env node
/* ScorX design check (plan section 6). Screenshots pages and fails on spec v1.1 rule breaks.

   SETUP (nothing here goes into the repo; there is no Gemfile or package.json)
     gem install jekyll jekyll-feed jekyll-sitemap
     # Serve the site on :4000 (pick one). The detached server does not rebuild: re-run the build line after CSS edits.
     jekyll serve --port 4000 --detach --no-watch --destination /tmp/scorx-site
     jekyll build --destination /tmp/scorx-site && python3 -m http.server 4000 -d /tmp/scorx-site
     # Optional, for the axe-core contrast check (scratch dir OUTSIDE the repo):
     mkdir -p /tmp/scorx-check && cd /tmp/scorx-check && npm init -y && npm i @axe-core/playwright
     # Playwright is preinstalled: require('playwright') works, do not run `playwright install`.

   USAGE
     node documentation/design/check.mjs / /pricing.html /blog/ --out /tmp/shots
     Options:
       --out DIR      where screenshots go (default ./check-shots)
       --base URL     default http://localhost:4000
       --axe DIR      directory that contains node_modules/@axe-core/playwright (default $AXE_DIR or /tmp/scorx-check)
       --no-axe       skip the contrast check
       --no-shots     run the checks without writing screenshots
       --width 375    only run one viewport (375, 768 or 1280)
       --scheme dark  only run one colour scheme (dark or light)
       --warn-teal    report teal-on-non-link as a warning instead of a failure (for half-migrated pages)
     Exit code 1 if anything fails.

   CHECKS (per page, per colour scheme, per width)
     horizontal scroll at 375 · text-overflow ellipsis or line clamp · box-shadow or gradient outside .x-device
     (and the trend-chart fill, .x-trend-fill) · fonts other than Inter or the system stack · more than one
     accent-filled button per <section> · more than one --achieve element or .x-hero-num per page ·
     .theme-dark/.theme-light outside .x-modes, or more than one .x-modes · a section line directly followed by
     an .x-band, or a line after the last section before the footer · teal text on non-link, non-data elements ·
     failed CSS/font requests · axe-core colour contrast (AA). */

import { createRequire } from 'node:module';
import fs from 'node:fs';
import path from 'node:path';

const require = createRequire(import.meta.url);
const { chromium } = require('playwright');

const argv = process.argv.slice(2);
const opt = { out: './check-shots', base: 'http://localhost:4000', axe: process.env.AXE_DIR || '/tmp/scorx-check', noAxe: false, noShots: false, width: null, scheme: null, warnTeal: false };
const paths = [];
for (let i = 0; i < argv.length; i++) {
  const a = argv[i];
  if (a === '--out') opt.out = argv[++i];
  else if (a === '--base') opt.base = argv[++i];
  else if (a === '--axe') opt.axe = argv[++i];
  else if (a === '--no-axe') opt.noAxe = true;
  else if (a === '--no-shots') opt.noShots = true;
  else if (a === '--width') opt.width = Number(argv[++i]);
  else if (a === '--scheme') opt.scheme = argv[++i];
  else if (a === '--warn-teal') opt.warnTeal = true;
  else if (a.startsWith('--')) { console.error('Unknown option ' + a); process.exit(2); }
  else paths.push(a);
}
if (!paths.length) { console.error('Usage: node check.mjs <path> [<path>...] [--out DIR]'); process.exit(2); }

let AxeBuilder = null;
if (!opt.noAxe) {
  try {
    const r = createRequire(path.join(path.resolve(opt.axe), 'x.js'));
    const m = r('@axe-core/playwright');
    AxeBuilder = m.AxeBuilder || m.default || m;
  } catch {
    console.warn(`! @axe-core/playwright not found in ${opt.axe}; skipping the contrast check (see SETUP at the top of this file).`);
  }
}

const widths = opt.width ? [opt.width] : [375, 768, 1280];
const schemes = opt.scheme ? [opt.scheme] : ['dark', 'light'];
if (!opt.noShots) fs.mkdirSync(opt.out, { recursive: true });

/* Runs inside the page. Returns { fails: [{rule, detail}], warns: [...] } */
function pageChecks({ width, warnTeal }) {
  const fails = [];
  const warns = [];
  const add = (rule, detail) => fails.push({ rule, detail });
  const cssVar = (name) => {
    const probe = document.createElement('span');
    probe.style.color = `var(${name})`;
    document.body.appendChild(probe);
    const c = getComputedStyle(probe).color;
    probe.remove();
    return c;
  };
  const sel = (el) => {
    let s = el.tagName.toLowerCase();
    if (el.id) s += '#' + el.id;
    const cls = (typeof el.className === 'string' ? el.className : '').trim().split(/\s+/).filter(Boolean).slice(0, 3);
    if (cls.length) s += '.' + cls.join('.');
    return s;
  };
  const visible = (el) => {
    const r = el.getBoundingClientRect();
    if (r.width === 0 || r.height === 0) return false;
    const cs = getComputedStyle(el);
    return cs.visibility !== 'hidden' && cs.display !== 'none' && cs.opacity !== '0';
  };
  const all = [...document.body.querySelectorAll('*')].filter((el) => !['SCRIPT', 'STYLE', 'NOSCRIPT', 'TEMPLATE'].includes(el.tagName));

  // 1. horizontal scroll at 375
  if (width <= 400 && document.documentElement.scrollWidth > window.innerWidth + 1) {
    const wide = all.filter((el) => visible(el) && el.getBoundingClientRect().right > window.innerWidth + 1).slice(0, 4).map(sel);
    add('horizontal-scroll', `scrollWidth ${document.documentElement.scrollWidth} > ${window.innerWidth}; e.g. ${wide.join(', ')}`);
  }

  // 2. ellipsis and line clamps
  const ell = all.filter((el) => { const cs = getComputedStyle(el); return visible(el) && (cs.textOverflow === 'ellipsis' || (cs.webkitLineClamp && cs.webkitLineClamp !== 'none')); });
  if (ell.length) add('ellipsis', `${ell.length} element(s): ${ell.slice(0, 4).map(sel).join(', ')}`);

  // 3. shadows and gradients outside .x-device
  const okFrame = (el) => el.closest('.x-device, .x-trend-fill, .x-trend');
  const deco = [];
  for (const el of all) {
    if (okFrame(el)) continue;
    for (const pseudo of [null, '::before', '::after']) {
      const cs = getComputedStyle(el, pseudo);
      if (pseudo && cs.content === 'none') continue;
      if (pseudo === null && !visible(el)) continue;
      const bs = cs.boxShadow;
      const bi = cs.backgroundImage;
      if (bs && bs !== 'none') deco.push(`${sel(el)}${pseudo || ''} box-shadow`);
      if (bi && bi.includes('gradient(')) deco.push(`${sel(el)}${pseudo || ''} gradient`);
    }
  }
  if (deco.length) add('shadow-or-gradient', `${deco.length}: ${[...new Set(deco)].slice(0, 6).join('; ')}`);

  // 4. fonts
  const okFont = /^(inter|system-ui|-apple-system|blinkmacsystemfont|segoe ui|roboto|sans-serif|ui-sans-serif)$/i;
  const badFonts = new Map();
  for (const el of all) {
    const hasText = [...el.childNodes].some((n) => n.nodeType === 3 && n.textContent.trim());
    if (!hasText || !visible(el)) continue;
    const first = getComputedStyle(el).fontFamily.split(',')[0].trim().replace(/^["']|["']$/g, '');
    if (!okFont.test(first)) badFonts.set(first, (badFonts.get(first) || []).concat(sel(el)));
  }
  for (const [f, els] of badFonts) add('font', `${f} on ${els.length} element(s), e.g. ${els.slice(0, 3).join(', ')}`);

  // 5. accent-filled buttons per section
  const accent = cssVar('--accent');
  const accentText = cssVar('--accent-text');
  const achieve = cssVar('--achieve');
  const achieveText = cssVar('--achieve-text');
  const btns = all.filter((el) => visible(el) && el.matches('a, button, input[type=submit], [role=button]') && getComputedStyle(el).backgroundColor === accent && !el.closest('header, footer'));
  const bySection = new Map();
  for (const b of btns) {
    const s = b.closest('section') || document.body;
    bySection.set(s, (bySection.get(s) || []).concat(sel(b) + ' "' + b.textContent.trim().slice(0, 24) + '"'));
  }
  for (const [s, list] of bySection) if (list.length > 1) add('accent-buttons', `${list.length} in ${sel(s)}: ${list.join(' | ')}`);

  // 6. one amber element and one hero number per page
  const amber = all.filter((el) => {
    if (!visible(el)) return false;
    const cs = getComputedStyle(el);
    if (cs.backgroundColor === achieve) return true;
    const hasText = [...el.childNodes].some((n) => n.nodeType === 3 && n.textContent.trim());
    return hasText && cs.color === achieveText && el.parentElement && getComputedStyle(el.parentElement).color !== achieveText;
  });
  if (amber.length > 1) add('achieve-count', `${amber.length} amber elements: ${amber.slice(0, 5).map(sel).join(', ')}`);
  const heroNums = document.querySelectorAll('.x-hero-num');
  if (heroNums.length > 1) add('hero-num-count', `${heroNums.length} .x-hero-num elements`);

  // 7. forced theme scopes
  const stray = [...document.querySelectorAll('.theme-dark, .theme-light')].filter((el) => !el.closest('.x-modes'));
  if (stray.length) add('theme-scope', `${stray.length} .theme-* outside .x-modes: ${stray.slice(0, 3).map(sel).join(', ')}`);
  const modes = document.querySelectorAll('.x-modes');
  if (modes.length > 1) add('x-modes-count', `${modes.length} .x-modes on the page`);

  // 8. line then band, and a line after the last section
  const hasLine = (el) => { const cs = getComputedStyle(el); return parseFloat(cs.borderBottomWidth) > 0 && cs.borderBottomStyle !== 'none'; };
  for (const band of document.querySelectorAll('.x-band')) {
    const prev = band.previousElementSibling;
    if (prev && hasLine(prev)) add('line-then-band', `${sel(prev)} keeps its line before an .x-band (use .x-section--end)`);
  }
  const secs = [...document.querySelectorAll('.x-section')];
  const lastSec = secs[secs.length - 1];
  if (lastSec) {
    const next = lastSec.nextElementSibling;
    const parentIsMain = lastSec.parentElement && lastSec.parentElement.matches('main, body');
    if (parentIsMain && !next && hasLine(lastSec)) add('line-before-footer', `${sel(lastSec)} is the last section but keeps its line`);
  }

  // 9. teal on non-link, non-data text
  const allowed = 'a, button, [aria-pressed="true"], .is-selected, .x-hero-num, .x-stat--accent, .x-stat__value--accent, .x-progress, svg, [data-teal-ok], label, .x-chip, .menu-toggle, summary';
  const teal = all.filter((el) => {
    if (!visible(el)) return false;
    const hasText = [...el.childNodes].some((n) => n.nodeType === 3 && n.textContent.trim());
    if (!hasText) return false;
    const c = getComputedStyle(el).color;
    if (c !== accent && c !== accentText) return false;
    return !el.closest(allowed);
  });
  if (teal.length) (warnTeal ? warns : fails).push({ rule: 'teal-non-link', detail: `${teal.length}: ${teal.slice(0, 5).map((el) => sel(el) + ' "' + el.textContent.trim().slice(0, 20) + '"').join('; ')}` });

  return { fails, warns };
}

const browser = await chromium.launch();
let failed = 0;
const summary = [];

for (const p of paths) {
  const slug = (p.replace(/^\/+|\/+$/g, '').replace(/[^\w]+/g, '-') || 'home');
  for (const scheme of schemes) {
    for (const width of widths) {
      const ctx = await browser.newContext({ viewport: { width, height: 900 }, colorScheme: scheme, reducedMotion: 'reduce', deviceScaleFactor: 1 });
      const page = await ctx.newPage();
      const reqFails = [];
      page.on('response', (r) => { const u = r.url(); if (r.status() >= 400 && u.startsWith(opt.base)) reqFails.push(`${r.status()} ${u.replace(opt.base, '')}`); });
      page.on('requestfailed', (r) => { if (r.url().startsWith(opt.base)) reqFails.push(`failed ${r.url().replace(opt.base, '')}`); });
      const url = opt.base.replace(/\/$/, '') + p;
      let res;
      try { res = await page.goto(url, { waitUntil: 'load', timeout: 30000 }); } catch (e) { reqFails.push('navigation: ' + e.message.split('\n')[0]); }
      if (res && res.status() >= 400) reqFails.push(`page ${res.status()}`);
      // trigger lazy images, then settle
      await page.evaluate(async () => { for (let y = 0; y < document.body.scrollHeight; y += 600) { window.scrollTo(0, y); await new Promise((r) => setTimeout(r, 40)); } window.scrollTo(0, 0); });
      await page.waitForTimeout(250);
      const { fails, warns } = await page.evaluate(pageChecks, { width, warnTeal: opt.warnTeal });
      for (const f of reqFails) fails.push({ rule: 'request', detail: f });
      if (AxeBuilder && (width === 1280 || width === 375)) {
        try {
          const axe = await new AxeBuilder({ page }).withRules(['color-contrast']).analyze();
          for (const v of axe.violations) fails.push({ rule: 'axe:' + v.id, detail: `${v.nodes.length} node(s), e.g. ${v.nodes.slice(0, 3).map((n) => n.target.join(' ') + ' ' + ((n.any[0] && n.any[0].message) || '').replace(/Element has insufficient color contrast of /, '').slice(0, 70)).join(' | ')}` });
        } catch (e) { warns.push({ rule: 'axe', detail: e.message.split('\n')[0] }); }
      }
      if (!opt.noShots) await page.screenshot({ path: path.join(opt.out, `${slug}-${width}-${scheme}.png`), fullPage: true });
      const tag = `${p} @${width} ${scheme}`;
      if (fails.length) failed++;
      summary.push({ tag, fails, warns });
      console.log(`${fails.length ? 'FAIL' : 'ok  '} ${tag}`);
      for (const f of fails) console.log(`       x ${f.rule}: ${f.detail}`);
      for (const w of warns) console.log(`       ! ${w.rule}: ${w.detail}`);
      await ctx.close();
    }
  }
}
await browser.close();
console.log(`\n${summary.length - failed}/${summary.length} page runs clean.` + (opt.noShots ? '' : ` Screenshots in ${path.resolve(opt.out)}`));
process.exit(failed ? 1 : 0);
