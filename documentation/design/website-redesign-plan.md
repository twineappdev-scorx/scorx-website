# Website redesign plan: design spec v1.0

Status: draft. Decision 2 settled; waiting on 1, 3, 4 and 5 · 17 December 2026
Source of truth: `documentation/design/scorx-design-spec-v1.md` (with `ScorXTheme.swift` alongside it)
Implementers: Sonnet sub-agents, one per work package. Each package lists the files it owns. A package never edits a file it doesn't own.

---

## 1. Where the site is today

There are two competing design systems:

| System | Files | Look | Pages |
|---|---|---|---|
| Legacy "Kinetic Sports Editorial" | `css/style.css` (3,724 lines) | Bebas Neue + Plus Jakarta Sans, 67 gradients, 57 box-shadows, glows, noise texture, 8 keyframe animations, 20–28px card radii | All pages (it holds nav, footer and base styles) |
| "Train + Measure" (Nov 2026) | `css/tokens.css`, `css/components.css` (`x-` prefix), `css/train.css` | Fraunces serif + Archivo, light by default, navy #0F2A44 / turquoise #00D4C4 | index, features, pricing, train, training-program, athletes, coaches |

Neither matches spec v1.0. The spec calls for Inter, dark by default, #0B1220 / #2EE6D0, flat full-width sections with hairlines, no shadows or gradients, and capsule buttons.

Other things the work has to deal with:
- `tokens.css` redefines `--font-display` and `--shadow-card`, which `style.css` also uses. That's why blog posts load only part of the new system (the `.x-scope` workaround).
- 14 pages hard-code their header and footer instead of using `_includes/` (see CLAUDE.md): 404, `sports/*/index.html`, card, blog, match, go.
- 11 pages have inline `<style>` blocks.
- CLAUDE.md says "MUST preserve turquoise #00D4C4, navy #0F2A44". Spec v1.0 replaces both, so CLAUDE.md has to change as part of this work.

## 2. Decisions needed before work starts

1. **The light-mode primary button fails WCAG AA.** White text on #0FA593 is 3.08:1. A 17px semibold label needs 4.5:1, which breaks spec section 9. Accent text on the light background (#0FA593 on #F7F8FA) is 2.9:1. The spec's own `accentText` #0B7F72 passes at 4.6:1.
   Recommendation: on the web in light mode, use `--on-accent: #0B1220` (6.08:1), which is how the Volt variant already works. Fix the app the same way.
2. **Fixed dark and light sections; visitors get no choice (decided 17 Dec 2026).** The site ignores `prefers-color-scheme` and has no theme toggle. The page is dark. Individual sections switch to the light palette with the `.on-light` class. This is a deliberate departure from spec section 10 ("light mode following the visitor's system setting"), so update the spec to match. The rule that decides which sections are light:
   - **Dark = the product:** hero, anything showing app screens, feature/pillar grids, and the closing call to action. Dark-UI screenshots sit naturally here.
   - **Light = the people:** stories and scenarios, reassurance ("Isn't this just more pressure?"), pricing, FAQ, testimonials, and long-form reading (blog posts, legal pages, support) as whole light pages.
   - Never use a light section only for variety. Two adjacent sections in the same palette are fine; a page shouldn't flip more than about six times.
   - No 8px `--bg-sunken` band where the palette changes, because the change already separates the groups. Bands stay for breaks inside the same palette.
   - The header and footer are always dark. `theme-color` is #0B1220 everywhere.
   - Remove the old `[data-theme]` and `prefers-color-scheme` code from `tokens.css`.
3. **Real screens only (spec section 10).** Most images in `images/` show the old app UI. A restyled site full of old screenshots breaks that rule and looks inconsistent. The owner needs to supply new screenshots (list in WP6). Until they arrive, the old images stay in place and are listed as known debt.
4. **Typography.** Inter replaces Fraunces, Archivo, Bebas Neue, Plus Jakarta Sans and Oswald everywhere, including big hero headings. A marketing site with only Inter will look quieter. That's what the spec asks for, and it matches the app.
5. **Brand marks.** Keep `images/Card.png`, favicon assets and `.brand-wordmark` as they are. The logo isn't part of this spec. Check that `Card.png` still reads well on #0B1220.

## 3. How app rules translate to the web

| App rule | Web interpretation |
|---|---|
| One primary action per screen | One accent-filled button per page section. Everything else is secondary or a tertiary link |
| Flat, no card in a card | Feature, pillar and sport grids become flat grid cells divided by 0.5px `--divider` lines: no shadow, no radius, no fill. Pricing tiers may use one bordered container each (one level only) |
| Sections separated by hairline or an 8pt band | Groups are separated by a palette change (decision 2), or by an 8px `--bg-sunken` band inside the same palette. No gradient or mesh backgrounds |
| Type scale (pt) | Same numbers in px for body and UI. Only hero h1 and section h2 scale up on desktop, using `clamp()` with these caps: h1 ≤ 56px, h2 ≤ 34px (`statXL`). Weight 700, sentence case, no uppercase eyebrows with letter-spacing |
| Stat block | `.x-stat`: label (13px, `--text-2`) above value (24px/600, tabular-nums). At most one accent value per block row |
| Session-type swatches | Game = solid accent, Training = 1.5px accent outline, Workout = solid `--text`. Wherever the site shows a calendar or legend |
| Motion | 0.25s ease-out only. Remove the keyframe animations, hover lifts, glows and parallax. Respect `prefers-reduced-motion` |
| Tap targets | Buttons 56px (primary), 36px (compact); chips 32px; every link or control ≥ 44px hit area on mobile |
| Truncation | No `text-overflow: ellipsis` or line clamps anywhere |

## 4. Token layer (the core of WP1)

`css/tokens.css` is rewritten with the spec tokens and loaded first on every page, including the blog layout. Delete the `.x-scope` workaround.

```css
:root {
  --bg:#0B1220; --bg-sunken:#070C16; --surface:#141C2B; --surface-raised:#1A2335;
  --border:#263043; --divider:#1E2738;
  --text:#EEF2F6; --text-2:#8C97AB; --text-3:#5E6A80;
  --accent:#2EE6D0; --accent-pressed:#22C7B4; --accent-text:#2EE6D0; --on-accent:#0B1220;
  --danger:#FF5A5F;
  --radius-field:12px; --radius-tile:8px; --radius-sheet:20px; --radius-pill:999px;
  --margin:16px; --s-xs:4px; --s-s:8px; --s-m:12px; --s-l:16px; --s-xl:24px; --s-xxl:32px;
  --font: Inter, system-ui, -apple-system, sans-serif;
  --ease: 0.25s ease-out;
  color-scheme: dark;
}
/* Light sections: a page-design choice, never a visitor setting (decision 2) */
.on-light {
  --bg:#F7F8FA; --bg-sunken:#ECEFF3; --surface:#FFFFFF; --surface-raised:#EEF1F5;
  --border:#D5DBE4; --divider:#E3E7ED; --text:#0B1220; --text-2:#5B6577; --text-3:#9AA3B2;
  --accent:#0FA593; --accent-pressed:#0B8C7D; --accent-text:#0B7F72;
  --on-accent:#0B1220; /* decision 1: #FFFFFF fails AA */
  --danger:#D92D3A;
  background: var(--bg); color: var(--text); color-scheme: light;
}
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

Load Inter from Google Fonts (400/600/700 with `font-feature-settings: "tnum"` available), or self-host the woff2 in `fonts/`. Self-hosting is preferred because it removes a third-party request.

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
  - `.x-section`, `.x-band`
  - `.x-swatch--game` / `--training` / `--workout` / `--empty`
  - `.x-device` (a CSS phone frame for real screenshots)
  - `.x-empty`
- Header: `--bg` with a 0.5px bottom divider, no blur, accent on the active link, and the "Download free" nav CTA as a compact primary button.
- Footer: flat on `--bg-sunken`.
- Set `theme-color` to #0B1220 on every page. Light sections use the `.on-light` scope only.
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
- Takes screenshots of every page the package touched at 375, 768 and 1280px, saved to the scratchpad. There's no system theme to test, but run one pass with `prefers-color-scheme: light` emulated to confirm nothing changes.
- Fails if any CSS contains `prefers-color-scheme` or `data-theme`.
- Fails on horizontal scroll at 375px, any `text-overflow: ellipsis`, any computed `box-shadow` or `background-image: linear-gradient` outside `.x-device`, and any font-family other than Inter or the system stack.
- Runs an axe-core contrast check (AA).
- Counts accent-filled buttons per `<section>`. More than one is a failure.

Each agent reports the spec section 11 checklist, ticked per page. The orchestrator reviews the screenshots before merging the next wave.

## 7. Risks

- **Jekyll-only pages.** Front-matter pages render only under Jekyll. The check script runs `jekyll serve` if it's available, otherwise falls back to the static files and lists the pages it couldn't render.
- **Parallel CSS edits.** WP2–WP5 never touch `style.css`, `tokens.css` or `components.css`. If one of them needs a new shared component, it stops and reports. The orchestrator adds it to WP1's files.
- **SEO.** Change no copy, headings, meta tags or structured data. This is visual only.
