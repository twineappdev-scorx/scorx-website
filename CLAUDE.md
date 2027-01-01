# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

---

## Project Overview

This is the official marketing website for **ScorX**, a multi-sport scoring and statistics iOS app. The site is a **static HTML/CSS website** with no build process, frameworks, or server-side code.

**Key Information:**
- **Website URL:** https://www.scorx.com.au
- **Target Platform:** iOS 18.0+
- **Contact Email:** scorxapp@gmail.com
- **Developer:** Twine App Dev
- **Tech Stack:** Pure HTML5, CSS3, vanilla JavaScript (minimal)

---

## Development Commands

### Running the Website Locally

**Recommended Method - Python HTTP Server:**
```bash
python3 -m http.server 8000
# Open browser to http://localhost:8000
```

**Alternative - Node.js:**
```bash
npx http-server -p 8000
```

**Alternative - Direct File Opening:**
```bash
# macOS
open index.html

# Linux
xdg-open index.html
```

### Validation & Testing

```bash
# Check for broken links (requires npm)
npx link-check index.html

# Validate HTML (requires validator)
npx html-validate *.html

# Check file sizes
ls -lh css/ images/
```

### Deployment

**Current Hosting:** GitHub Pages (assumed based on CNAME file)

```bash
# Commit and push to deploy (GitHub Pages auto-deploys from main branch)
git add .
git commit -m "Update website content"
git push origin main
```

**Alternative hosting platforms mentioned in README:**
- Vercel: `vercel` (requires Vercel CLI)
- Netlify: `netlify deploy --prod` (requires Netlify CLI)

---

## Code Architecture

### File Structure

```
scorx/
├── index.html              # Homepage - hero, features, sports showcase
├── features.html           # 12 detailed features
├── sports.html             # 16 sports (10 team + 6 racquet)
├── pricing.html            # 2 tiers (ScorX Free, ScorX Premium), from pricing.json
├── how-it-works.html       # 4-step guide
├── download.html           # App Store download page
├── support.html            # FAQ with 24+ questions
├── privacy.html            # Privacy policy (GDPR/CCPA compliant)
├── terms.html              # Terms of service
├── css/
│   ├── tokens.css          # Spec v1.1 tokens (colours, spacing, Inter)
│   ├── style.css           # Base styles, header, footer (~1,000 lines)
│   ├── components.css      # Shared x- components
│   └── pages/              # core, conversion, content, blog page groups
├── images/                 # App screenshots, badges, icons
├── robots.txt              # SEO directives
├── llms.txt                # AI/LLM structured data
└── CNAME                   # Custom domain config
```

### Design System

The site follows **ScorX design spec v1.1** (`documentation/design/scorx-design-spec-v1.1.md`, with the matching `ScorXTheme.swift`). Redesign plan and work packages: `documentation/design/website-redesign-plan.md`. The approved home page look: `documentation/design/home-mockup.html`.

**Tokens** live in `css/tokens.css` and nowhere else: surfaces (`--bg`, `--bg-sunken`, `--surface`, `--surface-raised`, `--border`, `--divider`), text (`--text`, `--text-2`, `--text-3`), accent (`--accent`, `--accent-pressed`, `--accent-text`, `--on-accent`), achievement amber (`--achieve`, `--achieve-text`, `--on-achieve`), `--danger`, radii, spacing, `--section-line` (2px), `--row-line` (0.5px), `--band` (10px), `--font` and `--ease`. Dark is the default on `:root`; light tokens are set inside `@media (prefers-color-scheme: light)`. Never hard-code a colour or use an old variable name (`--scorx-*`, `--navy`, `--turq`, `--ink` and the rest were removed).

**v1.1 rules in short:**
- Teal means taps, your data and your choice: buttons, links, active nav, selected chips, the hero number, chart lines. It is never a kicker, eyebrow, tick icon or decorative heading colour. In light mode teal text uses `--accent-text`.
- Amber (`--achieve`) means an achievement only (the "New PB" badge, a PB card): at most one amber element per page.
- One accent-filled button per section; at most one `.x-hero-num` per page.
- Flat sections ending on a 2px `--divider` line; a 10px `.x-band` between groups (never both; nothing after the last section). Flat divided grids, no cards in cards.
- The page follows the visitor's system light/dark setting and there is no toggle. `.theme-dark` / `.theme-light` force a palette and are used only inside the single `.x-modes` showcase on a page.
- Inter only (self-hosted, `fonts/`); sentence case; no uppercase letter-spaced eyebrows.
- No shadows, gradients, glows, blur, noise, hover lifts or looping animations. No `text-overflow: ellipsis` or line clamps. Tap targets 44px minimum.

**Layout:** container max `1120px` (`.x-container`), 16px page margin (32px from 768px).

### CSS Architecture

Stylesheet order on every page: `css/tokens.css`, `css/style.css`, `css/components.css`, then one page file from `css/pages/` (`core.css`, `conversion.css`, `content.css`, `blog.css`). Tool pages also load `css/train.css` or `css/card*.css`.

- `tokens.css` (~120 lines): spec v1.1 tokens, Inter `@font-face`, `.theme-dark` / `.theme-light`.
- `style.css` (~1,000 lines): reset, typography, header and navigation, footer, base buttons and the few legacy blocks still in use (blog post article styles, newsletter, brand wordmark).
- `components.css`: the shared `x-` components. The full list with copy-paste markup in dark and light is `documentation/design/components-demo.html` (sections, bands, grids, buttons, links, chips, stats, hero number, progress, PB badge, swatches, `.x-device`, `.x-modes`, FAQ, empty state, ticks, `.x-list`, `.x-prose`, `.x-table`, `.x-detail`, `.x-closer`).
- `css/pages/<group>.css`: page-group styles. Anything local to a page group is prefixed `x-local-`; when two groups need the same thing, promote it to `components.css` as an `x-` component.

New components: BEM-like names (`.x-name`, `.x-name__part`, `.x-name--variant`), tokens only, mobile-first. Check pages with `node documentation/design/check.mjs` (see the SETUP note at the top of that file).

### HTML Patterns

**Consistent Structure Across All Pages:**
```html
<!DOCTYPE html>
<html lang="en">
<head>
    <!-- Meta tags: charset, viewport, description, keywords -->
    <!-- Open Graph & Twitter Card tags -->
    <!-- Apple app banner -->
    <!-- Structured data (Schema.org JSON-LD) -->
    <link rel="stylesheet" href="./css/style.css">
    <link rel="icon" href="./images/favicon.png">
</head>
<body>
    <!-- Navigation header -->
    <main>
        <!-- Page content -->
    </main>
    <!-- Footer with links -->
</body>
</html>
```

**Navigation Menu:** Present on all pages, links to 9 main pages

**Footer:** Consistent across all pages with legal links, contact email, copyright

### SEO Implementation

**Every page includes:**
- Descriptive `<title>` tags (unique per page)
- Meta description (150-160 characters)
- Keywords meta tag
- Open Graph tags (Facebook/LinkedIn preview)
- Twitter Card tags
- Theme color for mobile browsers

**Structured Data (Schema.org):**
- Homepage: `SoftwareApplication` + `Organization` schemas
- Support page: `FAQPage` schema with Q&A pairs
- All pricing/feature data structured for AI parsing

**llms.txt File:**
- Structured data specifically for LLMs (ChatGPT, Claude, etc.)
- Key facts, pricing, use cases in plain text format
- Links to all major pages

---

## Important Constraints

### Jekyll on GitHub Pages
The site is built by **GitHub Pages' Jekyll** (`_config.yml`, `_includes/`, `_layouts/`, `_posts/`).
There is no local bundler or package.json. When making changes:
- Edit HTML/CSS files directly; pages with front matter (`---`) are Liquid-processed
- Header and footer come from `_includes/site-header.html` / `site-footer.html` on most root
  pages, but `404.html`, `sports/*/index.html`, `card/`, `blog/`, `match/` and `go/` hard-code
  theirs, so nav/footer changes must be made there too
- Contact email lives in `_config.yml` as `site.contact_email`
- `documentation/` is excluded from the build

### Placeholder Content to Replace

**Before production deployment:**
1. **App Store ID:** ✅ COMPLETED - Updated to `6753859833`
   - App Store ID has been updated in: `index.html`, `download.html`, `match/index.html`
   - Search pattern: `app-id=6753859833`

2. **Missing Images:** Add to `/images/` directory
   - `app-store-badge.svg` - Official Apple badge
   - `favicon.png` - 192x192 app icon
   - `social-preview.png` - 1200x630 Open Graph image
   - `twitter-card.jpg` - 1200x628 Twitter preview
   - Optional: App screenshots (screenshot-1.png, etc.)

### Brand Consistency Rules

**MUST preserve:**
- The v1.1 palette from `css/tokens.css` (accent `#2EE6D0` dark / `#0FA593` light, background `#0B1220` dark / `#F7F8FA` light). The old turquoise #00D4C4 and navy #0F2A44 are retired, and so are Fraunces, Archivo, Bebas Neue and Plus Jakarta Sans on the site
- **Logo assets come from the favicon, never hand-drawn or typed:**
  - App icon / tile anywhere: `images/favicon192.png` (or `favicon32.png` for tab icons)
  - Wordmark: "SCOR" in bold caps + the favicon's X mark (`images/brand/scorx-mark-on-dark.png` on dark backgrounds, `scorx-mark-on-light.png` on light). Use the `.brand-wordmark` class. Never write "ScorX" with a typed X as a logo
  - Full logo image: `images/Card.png` (site header)
  - `images/scorx.png` is an old icon. Don't use it
- Clean, flat, iOS-inspired design that matches the app (spec v1.1)
- Mobile-first responsive approach
- Accessibility (WCAG AA compliance)

**Content tone:**
- Professional but approachable
- Sports-focused audience (parents, coaches, players)
- Australian English spelling
- Avoid technical jargon unless explaining features

---

## Content Guidelines

### Sports Coverage
**16 Sports Supported** (DO NOT add/remove without product team approval):

**Team Sports (10):**
- AFL, Basketball, Netball, Rugby Union, Rugby League, Touch Rugby, Soccer, Field Hockey, Volleyball, Water Polo

**Racquet Sports (6) — simplified game tracking only (not full stat recording):**
- Tennis, Badminton, Squash, Racquetball, Pickleball, Table Tennis

### Pricing Tiers
**`pricing.json` is the single source of truth.** Read it before writing any pricing copy;
the tier model changed in April 2026, on 2026-11-19 and on 2026-12-10, and older pages may still be stale.
**`documentation/app-facts.md` is the feature and tier reference** (verified with the owner
2026-11-19). Don't use the app's internal name "Basic" in site copy; the tier is "ScorX Free".

1. **ScorX Free:** $0 forever. Limits: 5 teams, 25 players, 20 saved games (in total; at
   the cap a new game can't be saved until one is deleted or you upgrade). Includes all
   scoring, tracking and coaching tools, age/sex benchmarking, the workout logger, the
   Training Program builder (build your own or add your coach's, run and schedule it), PB
   tags, and all Train tools except AI recommendations, the full run drill library, ScorX
   templates and AI plans, and PB detail and cards. No credit card.
2. **ScorX Premium:** A$4.99/month or A$49.99/year. Unlimited teams, players, games and
   custom metrics; AI training recommendations; ScorX templates and AI plans (18+ only);
   PB improvement, celebration and PB cards; full run drill library and custom run
   drills; voice stat recording; full Player Card library and Share Cards; AI Season
   Narratives; PDF/CSV export and iCloud sync. 30-day free trial of full Premium, no card
   required. Family Sharing for up to 5 members.

**Not currently offered (2026-12-26), so keep out of site copy:** AI training recommendations and AI athleticism insight, AI plans, ScorX-written programs (templates are unreleased until reviewed), and AI Season Narratives (not in the app). This overrides the lines above that mention them.

The old **Family**, **Coach** and **Club** tiers no longer exist. Premium replaced Family
and Coach; all coaching tools are now free with no exceptions. Never reintroduce these tier
names into site copy.

### Key Statistics & Claims
When updating content, maintain these established claims:
- "Track 100+ customizable statistical activities"
- "Setup takes less than 2 minutes"
- "Works completely offline"
- "30-day free trial, no credit card required"
- "16 sports supported"
- "14 athleticism metrics" (plus custom metrics: 1 on Free, unlimited on Premium)

Training Program (app 2.16): it starts on Train with "Set my goal", and the steps are
Big dream, Nail first, Where you're at, Your week, My program. Never say "S&C plan" or "Plan card". ScorX never suggests a
weight. Say "ScorX-written programs are for adults (18+)" and make no safety or medical
claims. Full detail: `documentation/app-facts.md`.

Never claim: unlimited/no caps on Free, "10 metrics", benchmarking as Premium, or "no tracking"
(PostHog analytics is live in the app; say "No ads. We never sell your data. Data collection is opt-in and only used to improve the app.").

---

## Common Tasks

### Updating Content

**To update pricing:**
1. Edit `pricing.html` - main pricing page
2. Edit `index.html` - pricing teaser section
3. Update Schema.org JSON-LD in `index.html` head
4. Update `llms.txt` pricing section

**To add a new feature:**
1. Add to `features.html` in the features grid
2. Add summary to `index.html` features section
3. Update feature count in meta descriptions if needed
4. Update `llms.txt` if it's a major feature

**To update FAQ:**
1. Edit `support.html`
2. Add new `<div class="faq-item">` with question/answer
3. Update FAQPage schema in `<script type="application/ld+json">`

### Updating Styles

**CSS editing approach:**
1. Locate the component in `css/components.css` (shared) or the page group file in `css/pages/` (check the CSS architecture section above)
2. Use existing CSS variables wherever possible
3. Test responsive behavior at 3 breakpoints: mobile (375px), tablet (768px), desktop (1280px+)
4. Maintain consistency with existing components

**Adding new components:**
- Follow BEM-like naming: `.component-name`, `.component-name__element`, `.component-name--modifier`
- Use CSS variables for colors, spacing, shadows
- Add mobile-first media queries at bottom of file
- Document major additions with CSS comments

### Testing Checklist

Before committing changes:
- [ ] Test in Safari (iOS and macOS)
- [ ] Test in Chrome (desktop and mobile)
- [ ] Verify responsive design at 375px, 768px, 1280px widths
- [ ] Check all internal links work
- [ ] Validate HTML (no broken tags)
- [ ] Check for color contrast issues (WCAG AA)
- [ ] Verify meta tags are present on new pages
- [ ] Test with screen reader if modifying navigation/semantics

---

## Version History

**v1.1 - January 2025** (Current)
- Added 5 new pages (features, sports, pricing, how-it-works, download)
- Expanded from 9 to 16 sports (Volleyball and Water Polo added to team sports)
- Complete pricing tier documentation
- Comprehensive FAQ (24+ questions)
- Enhanced SEO with Schema.org structured data
- Mobile-responsive enhancements

**v1.0 - October 2024**
- Initial release with 4 pages
- 9 sports supported
- Basic pricing structure

---

## Quick Reference

### File Locations
- **CSS Variables (design tokens):** `css/tokens.css`
- **Shared components:** `css/components.css`, demo at `documentation/design/components-demo.html`
- **Design spec and plan:** `documentation/design/scorx-design-spec-v1.1.md`, `documentation/design/website-redesign-plan.md`
- **Navigation HTML:** Top of every `.html` file
- **Footer HTML:** Bottom of every `.html` file
- **Schema.org Data:** `<script type="application/ld+json">` in `<head>`

### App Store Information
✅ App Store ID has been updated to: **6753859833**
- Updated in: `index.html`, `download.html`, `match/index.html`
- App Store URL: `https://apps.apple.com/app/6753859833`

### Contact Information
- **Support Email:** scorxapp@gmail.com
- **Domain:** scorx.com.au
- **Company:** Twine App Dev
- **Copyright:** © 2025 Twine App Dev

---

## Notes for Future Development

**Performance Optimization:**
- Consider adding WebP images with PNG fallbacks
- Implement lazy loading for images below fold
- Minify CSS for production (currently un-minified for readability)
- Consider adding service worker for offline functionality

**Conversion Rate Optimization:**
- Refer to `scorx-website-improvement-plan.md` for detailed CRO recommendations
- Test hero video/animation (mentioned in improvement plan)
- A/B test CTA copy variations
- Add testimonials/social proof when available

**Analytics Recommendations:**
- Use privacy-first analytics (Plausible or Fathom recommended in README)
- Track App Store badge click-through rate as primary KPI
- Monitor bounce rate by page
- Track mobile vs desktop traffic split
