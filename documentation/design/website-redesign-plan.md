# Website redesign plan: design spec v1.1

Status: draft, reworked for spec v1.1 (revised 13 Dec 2026). Decisions 1 and 2 settled; waiting on 3, 4 and 5 · 17 December 2026
Source of truth: `documentation/design/scorx-design-spec-v1.1.md` (with the matching `ScorXTheme.swift` alongside it; both copied from the app repo on 17 Dec 2026)
Implementers: Sonnet sub-agents, one per work package. Each package lists the files it owns. A package never edits a file it doesn't own.

---

## 1. Where the site is today

There are two competing design systems:

| System | Files | Look | Pages |
|---|---|---|---|
| Legacy "Kinetic Sports Editorial" | `css/style.css` (3,724 lines) | Bebas Neue + Plus Jakarta Sans, 67 gradients, 57 box-shadows, glows, noise texture, 8 keyframe animations, 20–28px card radii | All pages (it holds nav, footer and base styles) |
| "Train + Measure" (Nov 2026) | `css/tokens.css`, `css/components.css` (`x-` prefix), `css/train.css` | Fraunces serif + Archivo, light by default, navy #0F2A44 / turquoise #00D4C4 | index, features, pricing, train, training-program, athletes, coaches |

Neither matches spec v1.1. The spec calls for Inter, dark by default with system light mode, #0B1220 / #2EE6D0 with amber only for achievements, flat full-width sections ending on 2px dark lines, no shadows or gradients, and capsule buttons.

Other things the work has to deal with:
- `tokens.css` redefines `--font-display` and `--shadow-card`, which `style.css` also uses. That's why blog posts load only part of the new system (the `.x-scope` workaround).
- 14 pages hard-code their header and footer instead of using `_includes/` (see CLAUDE.md): 404, `sports/*/index.html`, card, blog, match, go.
- 11 pages have inline `<style>` blocks.
- CLAUDE.md says "MUST preserve turquoise #00D4C4, navy #0F2A44". Spec v1.1 replaces both, so CLAUDE.md has to change as part of this work.

## 2. Decisions needed before work starts

1. **Settled by spec v1.1:** light-mode button labels are navy (`onAccent` #0B1220, 6.1:1). Teal text in light mode always uses `accentText` #0B7F72; `accent` #0FA593 is for fills, outlines and chart lines only.
2. **The page follows the visitor's system setting, and some sections show both modes (decided 17 Dec 2026).** This replaces an earlier idea of fixing sections as dark or light.
   - The page uses dark tokens on `:root` and light tokens inside `@media (prefers-color-scheme: light)`, as spec section 10 says. There's no toggle.
   - `.theme-dark` and `.theme-light` force one palette whatever the system setting. Use them **only** in "both modes" showcases, never to stripe a page for variety.
   - Showcase component: `.x-modes`, a full-width split with a dark half and a light half, each with a real app screenshot in that mode and a one-line caption. It stacks on mobile. A 2px `--divider` line above the split keeps the light half visible on a light page; a band follows it. Reference: `home-mockup.html`, "Dark for night games. Light for the sideline sun."
   - Where showcases go: home (one), `features.html` (one), `download.html` (optional). No more than one per page.
   - The showcase needs matching dark and light screenshots of the **new** UI. `images/newhomelandingdark.webp` / `newhomelandinglight.webp` show the old design and are placeholders only (see decision 3).
   - `theme-color` gets two meta tags with `media` (dark #0B1220, light #F7F8FA).
   - Remove the old `[data-theme]` code from `tokens.css`.
3. **Real screens only (spec section 10).** Most images in `images/` show the old app UI. A restyled site full of old screenshots breaks that rule and looks inconsistent. The owner needs to supply new screenshots (list in WP6). Until they arrive, the old images stay in place and are listed as known debt.
4. **Typography.** Inter replaces Fraunces, Archivo, Bebas Neue, Plus Jakarta Sans and Oswald everywhere, including big hero headings. A marketing site with only Inter will look quieter. That's what the spec asks for, and it matches the app.
5. **Brand marks.** Keep `images/Card.png`, favicon assets and `.brand-wordmark` as they are. The logo isn't part of this spec. Check that `Card.png` still reads well on #0B1220.

## 3. How app rules translate to the web

What changed from v1.0 to v1.1 that the site must pick up: darker `bgSunken` and `divider` (#04070D in dark, #E6EAF0 sunken in light), 2px section lines and 10px bands, teal limited to taps, your data and your choice, the new amber `achieve` colour, heavy hero numbers, selected chips as teal outlines, outline workouts, the mixed-day tile, and entrance motion.

| App rule | Web interpretation |
|---|---|
| One primary action per screen | One accent-filled button per page section. Everything else is secondary or a tertiary link |
| Flat, carved not lifted | Feature, pillar and sport grids become flat grid cells divided by 0.5px `--divider` lines: no shadow, no radius, no fill, never a lighter background. Pricing tiers may use one 1px `--border` container each (one level only) |
| Every section ends on a 2pt line; 10pt band between groups (§5.1) | Every `.x-section` ends on a 2px `--divider` line. Related sections form a group; groups are split by a 10px `--bg-sunken` band. Never a line and a band together, and nothing after the last section before the footer. Home groups: hero + pillars · story, how it works, both modes · season + train · pricing, fair question, FAQ · closer |
| Teal means you (§2.3) | Teal only on things you click (buttons, links, active nav, selected chips) and on data (the hero number, chart lines, progress). Kickers, eyebrows, tick icons and decorative headings are `--text-2` or `--text`, never teal. Light mode: teal text uses `--accent-text` |
| Amber means you achieved something (§2.5) | At most one amber element per page, and only for an achievement: the "New PB" badge (24px capsule, trophy icon, navy text) beside a line about PB tags, or a PB card screenshot. Never as a highlight, price or warning |
| Hero area (§6.10) | One hero number per page: 34px, weight 800, tracking −0.02em, tabular, `--accent-text`, with a 15px `--text-2` caption beside it (home: "$0 · to start, no credit card"). It may add one visual (a trend chart or a 10px progress bar), and only from real data |
| Typography (§3) | Inter only; character comes from weight and tight tracking, not a display face. h1 clamp to 56px, weight 800, tracking −0.03em. h2 clamp 22–34px, weight 700. Sentence case, no uppercase eyebrows with letter-spacing. At most three sizes per section |
| Stat block | `.x-stat`: label (13px, `--text-2`) above value (24px/600, tabular-nums). At most one emphasised value per section: `--accent-text` (headline result) or `--achieve-text` (an achievement count) |
| Session-type swatches (§2.4) | Game = solid accent; Training = 1.5px accent outline; Workout = 1.5px `--text` outline; Mixed = accent outline with a 2px `--text-2` diagonal; Recovery = `--surface` with a leaf; planned = dashed (2.5px game, 1px others). Always labelled |
| Chips and segments (§6.4) | Unselected = 1px `--border`, `--text-2`. Selected = 1.5px accent outline, `--accent-text`, no fill (the old solid `--text` fill is gone) |
| Progress (§6.11) | 10px capsule, `--surface-raised` track, accent fill, grows in once (0.8s) |
| Motion (§7) | 0.25s ease-out for state changes. Entrance motion plays once: hero number rises 8px (0.6s), bars grow (0.8s), chart lines draw (1.1s). Nothing else animates: no hover lifts, glows, parallax or looping keyframes. All of it off under `prefers-reduced-motion` |
| Gradients | None, except the faint accent fill under a trend-chart line (28% → 0%) |
| Tap targets | Buttons 56px (primary), 36px (compact); chips 32px inside a 44px hit area; every link or control ≥ 44px on mobile |
| Truncation | No `text-overflow: ellipsis` or line clamps anywhere |

## 4. Token layer (the core of WP1)

`css/tokens.css` is rewritten with the spec tokens and loaded first on every page, including the blog layout. Delete the `.x-scope` workaround.

```css
:root {
  --bg:#0B1220; --bg-sunken:#04070D; --surface:#141C2B; --surface-raised:#1A2335;
  --border:#263043; --divider:#04070D;
  --text:#EEF2F6; --text-2:#8C97AB; --text-3:#5E6A80;
  --accent:#2EE6D0; --accent-pressed:#22C7B4; --accent-text:#2EE6D0; --on-accent:#0B1220;
  --achieve:#FFB547; --achieve-text:#FFB547; --on-achieve:#0B1220;
  --danger:#FF5A5F;
  --radius-field:12px; --radius-tile:8px; --radius-sheet:20px; --radius-pill:999px;
  --margin:16px; --s-xs:4px; --s-s:8px; --s-m:12px; --s-l:16px; --s-xl:24px; --s-xxl:32px;
  --section-line:2px; --row-line:0.5px; --band:10px; --progress:10px;
  --font: Inter, system-ui, -apple-system, sans-serif;
  --ease: 0.25s ease-out;
  color-scheme: dark;
}
@media (prefers-color-scheme: light) {
  :root {
    --bg:#F7F8FA; --bg-sunken:#E6EAF0; --surface:#FFFFFF; --surface-raised:#EEF1F5;
    --border:#D5DBE4; --divider:#E3E7ED;
    --text:#0B1220; --text-2:#5B6577; --text-3:#9AA3B2;
    --accent:#0FA593; --accent-pressed:#0B8C7D; --accent-text:#0B7F72; --on-accent:#0B1220;
    --achieve:#F5A524; --achieve-text:#A15C00; --on-achieve:#0B1220;
    --danger:#D92D3A;
    color-scheme: light;
  }
}
/* .theme-dark / .theme-light: the same two token sets, forced, for .x-modes showcases only.
   Values match ScorXTheme.swift Palette exactly. Spec §10's CSS block omits --accent-pressed
   and --surface-raised; they come from the Swift file. */
```

**Alias layer.** Map every old variable to the new tokens so all pages change colour the moment WP1 ships. This makes the later work packages safe to run in any order:

- `--scorx-turquoise`, `--scorx-bright-turquoise`, `--turq`, `--turq-bright` → `var(--accent)`
- `--turq-ink` → `var(--accent-text)`
- `--scorx-deep-navy`, `--navy`, `--canvas` → `var(--bg)`
- `--ink` → `var(--text)`
- `--mid` → `var(--text-2)`
- `--faint` → `var(--text-3)`
- `--line` → `var(--divider)`
- `--line-strong` → `var(--border)`
- `--shadow-*` → `none`
- `--scorx-gradient-*`, `--grad-*` → the flat colour they replace

Rename the clashing `--font-display` and `--shadow-card` so both stylesheets can load together. Mark the alias block "remove in WP7".

Load Inter from Google Fonts (400/500/600/700/800 with `font-feature-settings: "tnum"` available), or self-host the woff2 in `fonts/`. Self-hosting is preferred because it removes a third-party request.

## 5. Work packages

All sub-agents run on Sonnet 5.5. WP1 must finish before the others start. WP2–WP5 run in parallel because their file ownership doesn't overlap. WP6 and WP7 run after them. Each package ends with its own Playwright check (section 6) and a commit on `claude/zealous-ramanujan-cckgl3`.

**WP1 Foundation (1 agent, sequential).** Owns `css/tokens.css`, `css/components.css`, the first ~400 lines of `css/style.css` (variables, reset, typography, nav, footer, buttons), `_includes/site-header.html`, `_includes/site-footer.html`, `_layouts/default.html`, `_layouts/post.html`.
- Rewrite tokens with the alias layer (section 4).
- Base styles: body `--bg` / `--text` / Inter 17px / 1.5 line height.
- Shared components in `components.css`, with names kept where they already exist:
  - `.x-btn` (primary, secondary, destructive, compact; pressed state with 0.97 scale and `--accent-pressed`)
  - `.x-link` (tertiary, with a chevron)
  - `.x-field`
  - `.x-chip` (selected/unselected)
  - `.x-stat` / `.x-stat-row` (2–4 columns)
  - `.x-section` (ends on the 2px line), `.x-section--end` (no line), `.x-band` (10px)
  - `.x-hero-num` (statXL with caption, rise-in), `.x-progress`, `.x-badge-pb` (amber)
  - `.x-swatch--game` / `--training` / `--workout` / `--mixed` / `--recovery` / `--empty`, plus `--planned`
  - `.x-device` (a CSS phone frame for real screenshots)
  - `.x-empty`
- Header: `--bg` with a 2px `--divider` bottom line, no blur, `--accent-text` on the active link, and the "Download free" nav CTA as a compact primary button.
- Footer: flat on `--bg-sunken`.
- Two `theme-color` meta tags with `media` (dark #0B1220, light #F7F8FA).
- `.x-modes` both-modes showcase (decision 2).
- Reference implementation of the section rule: `documentation/design/home-mockup.html`.
- Build `documentation/design/components-demo.html` showing every component in dark and light. Later agents copy markup from it.

**WP2 Core marketing pages (1 agent).** Owns `index.html`, `athletes.html`, `coaches.html`, `features.html`, `train.html`, `training-program-app.html`, `css/train.css`, and a new `css/pages/core.css`.
- Rebuild sections with WP1 components.
- Replace card grids with flat divided grids.
- Use one primary CTA per section.
- Turn hero stats into stat blocks.
- Put screenshots in `.x-device` frames.
- Remove the inline `<style>` in `index.html`.

**WP3 Conversion and comparison pages (1 agent).** Owns `pricing.html`, `download.html`, `how-it-works.html`, `compare.html`, `scorx-vs-gamechanger.html`, `scorx-vs-rookie-me.html`, `free-junior-afl-stats-app.html`, `afl-rotations-app.html`, `about.html`, and a new `css/pages/conversion.css`.
- Pricing: two tiers, one bordered container each. Premium gets the only accent button, and its price is the single accent stat.
- Comparison tables: hairline rows, no zebra fills.
- Pricing copy must match `pricing.json`. This is a restyle only: change no copy unless it's truncated.

**WP4 Sports, support and legal pages (1 agent).** Owns `sports.html`, `sports/**`, `support.html`, `privacy.html`, `terms.html`, `404.html`, `go/index.html`, `match/index.html`, `_includes/faq.html`, and a new `css/pages/content.css`.
- Hard-coded headers and footers must match WP1's include markup exactly. Copy them; don't reinvent.
- Turn the FAQ accordion into hairline rows with a chevron and a 44px hit area.
- Legal pages: 65–75 character line length.
- Sport cards: flat grid. Initials are banned (use full sport names).

**WP5 Blog and tools (1 agent).** Owns `blog/**`, `_posts/**` (front matter and inline styles only, never body copy), `_includes/card-cta.html`, `card/**` (page UI only), `final-score-graphic.html`, `player-stat-graphic.html`, `sports-graphic-generator.html`, `css/card*.css`, `css/consent.css`, and a new `css/pages/blog.css`.
- Blog: body 18px, measure 65–75ch, h2 in `section` style (22px/700), links in `--accent-text`.
- Card composer controls use `.x-field`, `.x-chip` and `.x-btn`.
- **Don't restyle the generated card images.** They mirror the app's Player Card output. Raise any mismatch with the owner instead of changing it.

**WP6 Screenshots and imagery (owner plus 1 agent).** Comes after decision 3.
- The agent writes `documentation/asset-requests.md` entries listing every screenshot shown on the site and which new-UI screen replaces it (dark mode, iPhone, PNG).
- When the owner supplies the new files, the agent converts them to WebP and swaps them in.
- It also regenerates `social-preview` / OG images on the new palette.

**WP7 Cleanup and docs (1 agent, last).**
- Delete dead legacy CSS from `style.css`: unused selectors (check with a grep across all HTML), gradients, keyframes, the noise texture, Google font imports for retired fonts, `fonts/oswald*` and `fonts/archivo*` if they're unused.
- Remove the alias layer once nothing references the old variables.
- Update CLAUDE.md: Design System, Brand Consistency, and the CSS architecture line numbers. Point to `documentation/design/`.
- Target: `style.css` under 1,500 lines.

## 6. Verification (every package, then a final pass)

A Playwright script (`documentation/design/check.mjs`, written in WP1) that:
- Takes screenshots of every page the package touched at 375, 768 and 1280px, saved to the scratchpad. Capture each page twice, emulating `prefers-color-scheme` dark and light.
- Fails if `.theme-dark` or `.theme-light` appears outside `.x-modes`, or if there's more than one `.x-modes` per page.
- Fails on horizontal scroll at 375px, any `text-overflow: ellipsis`, any computed `box-shadow` or `background-image: linear-gradient` outside `.x-device`, and any font-family other than Inter or the system stack.
- Runs an axe-core contrast check (AA).
- Counts accent-filled buttons per `<section>`. More than one is a failure.
- Fails on more than one element using `--achieve` per page, more than one `.x-hero-num` per page, an `.x-section` followed directly by `.x-band` that still has its line, or teal (`--accent`/`--accent-text`) as the colour of a non-link, non-data element (kickers, ticks, headings).

Each agent reports the spec section 11 checklist, ticked per page. The orchestrator reviews the screenshots before merging the next wave.

## 7. Risks

- **Jekyll-only pages.** Front-matter pages render only under Jekyll. The check script runs `jekyll serve` if it's available, otherwise falls back to the static files and lists the pages it couldn't render.
- **Parallel CSS edits.** WP2–WP5 never touch `style.css`, `tokens.css` or `components.css`. If one of them needs a new shared component, it stops and reports. The orchestrator adds it to WP1's files.
- **SEO.** Change no copy, headings, meta tags or structured data. This is visual only.
