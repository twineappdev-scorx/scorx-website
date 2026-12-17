# ScorX design specification

Version 1.0 · December 2026
Applies to: iOS app (SwiftUI) and scorx.com.au

This document is the single source of truth for how ScorX looks and behaves. Every redesigned screen should be checked against it. If a screen needs something this spec doesn't cover, add it here first, then build it.

---

## 1. Principles

1. **The numbers are the hero.** Big stats, small labels. A screen earns its place by showing a player something about their game or training at a glance.
2. **One accent, used sparingly.** Teal marks what you can tap and what matters most. If everything is teal, nothing is.
3. **Flat, not nested.** Content sits on the page in full-width sections separated by hairline dividers. Never a card inside a card. Containers are only used for things you type into or tap.
4. **One primary action per screen.** It is obvious, large and in the same place every time.
5. **Calm for parents, quick for kids.** Plain words, no jargon, nothing truncated, every action reachable with one thumb.

---

## 2. Colour

Dark mode is the default. Light mode follows the iOS system setting and exists mainly for sideline use in bright sun.

### 2.1 Dark palette

| Token | Hex | Use |
|---|---|---|
| `bg` | #0B1220 | Screen background |
| `bgSunken` | #070C16 | 8pt bands between major sections, behind sheets |
| `surface` | #141C2B | Inputs, calendar day cells, selected rows |
| `surfaceRaised` | #1A2335 | Avatars, icon tiles, sheet background |
| `border` | #263043 | Input and outline button borders (1pt) |
| `divider` | #1E2738 | Hairlines between rows and sections (0.5pt) |
| `textPrimary` | #EEF2F6 | Titles, values, body |
| `textSecondary` | #8C97AB | Labels, metadata, helper text |
| `textTertiary` | #5E6A80 | Disabled, empty-day numbers. Never for essential info |
| `accent` | #2EE6D0 | Primary buttons, links, active tab, record button, PBs |
| `accentPressed` | #22C7B4 | Pressed state of accent elements |
| `onAccent` | #0B1220 | Text and icons on accent fills |
| `danger` | #FF5A5F | Destructive actions only (discard, delete) |

### 2.2 Light palette

| Token | Hex |
|---|---|
| `bg` | #F7F8FA |
| `bgSunken` | #ECEFF3 |
| `surface` | #FFFFFF |
| `surfaceRaised` | #EEF1F5 |
| `border` | #D5DBE4 |
| `divider` | #E3E7ED |
| `textPrimary` | #0B1220 |
| `textSecondary` | #5B6577 |
| `textTertiary` | #9AA3B2 |
| `accent` | #0FA593 (fills) |
| `accentText` | #0B7F72 (teal text and links on white, for contrast) |
| `onAccent` | #FFFFFF |
| `danger` | #D92D3A |

### 2.3 Rules

- Off-white (`textPrimary`) and the accent are the only bright colours on screen. No orange, purple or extra category colours.
- Never put teal text on a teal-tinted background. Never put body paragraphs in teal.
- `danger` appears only on destructive actions, never as decoration.
- Swapping the brand accent means changing `accent`, `accentPressed` and `onAccent` only. Alternative tested: Volt #C6F432 with `onAccent` #0B1220.

### 2.4 Session types (one accent only)

Session types are told apart by fill style, always paired with a label or icon:

| Type | Style |
|---|---|
| Game | Solid `accent` |
| Training | `accent` outline, 1.5pt, transparent fill |
| Workout (S&C) | Solid `textPrimary` (off-white) |
| Nothing logged | `surface` |

---

## 3. Typography

iOS: SF Pro (system font) with Dynamic Type. Web: Inter, falling back to the system UI font.
Stats use tabular (monospaced) digits so numbers don't jump as they change.

| Style | Size / weight | Use |
|---|---|---|
| `statXL` | 34 / bold, tabular | Live score, single hero number |
| `title` | 28 / bold | Screen titles (only on top-level screens) |
| `section` | 22 / bold | Section headings ("Visibility") |
| `stat` | 24 / semibold, tabular | Stats in activity cards |
| `headline` | 17 / semibold | Card titles, field labels, row titles |
| `body` | 17 / regular | Body text, field values |
| `subhead` | 15 / regular | Secondary lines, helper text |
| `caption` | 13 / regular | Stat labels, metadata, tab labels |
| `micro` | 11 / medium | Calendar weekday letters only |

### Rules

- At most three type sizes in any one card.
- **Labels sit above values.** Label in `caption` and `textSecondary`, value in `stat` and `textPrimary`.
- Units are smaller than the number: "5:26" in `stat`, "/km" in `caption`.
- Sentence case everywhere: "Save activity", not "Save Activity".
- **Nothing is ever truncated with "…".** Shorten the copy, wrap to two lines, or redesign. Truncated text is the main cause of the "confusing" feel in the current app.

---

## 4. Spacing, size and shape

Everything sits on a 4pt grid.

| Token | Value | Use |
|---|---|---|
| `xs` | 4 | Icon to label |
| `s` | 8 | Inside chips, between stacked label and value |
| `m` | 12 | Between related rows |
| `l` | 16 | Screen side margins, padding inside sections |
| `xl` | 24 | Between sections on a form |
| `xxl` | 32 | Above major section headings |

| Element | Size |
|---|---|
| Screen side margin | 16pt (never less) |
| Minimum tap target | 44 × 44pt |
| Primary button height | 56pt |
| Input height | 56pt (single line) |
| Chip height | 32pt |
| Tab bar height | 49pt, plus safe area |
| Record button | 56pt circle, raised 12pt above tab bar |

| Shape | Radius |
|---|---|
| Buttons, chips, toggles | Capsule (fully rounded) |
| Inputs, selects, text areas | 12pt |
| Calendar day cells, icon tiles | 8pt |
| Sheets | 20pt top corners |
| Sections, lists, activity cards | 0 (they run edge to edge) |

---

## 5. Layout

### 5.1 Page structure

1. Header: avatar or back control, title, at most one trailing icon.
2. Content as full-width sections, each with 16pt side padding.
3. Sections are separated by a 0.5pt `divider` line, or an 8pt `bgSunken` band between unrelated groups (e.g. the weekly summary and the activity feed).
4. A sticky bottom action bar holds the primary action on forms and flows.

### 5.2 Nesting rules (fixes the "amateur" look)

- **One level of container, maximum.** An input can sit in a section. A section never sits in a card, and a card never sits in a card.
- Don't use SwiftUI's default `.insetGrouped` lists. Use `ScrollView` + `LazyVStack` with custom section and row views, or `List` with `.listStyle(.plain)`, `.scrollContentBackground(.hidden)` and custom row backgrounds and separators.
- No default grey grouped backgrounds, no system-blue tint, and no mismatched navigation bar materials. Set `.toolbarBackground(bg)` and `.tint(accent)` once, at the root.
- Every screen uses the same header pattern (section 6.1). No mix of large titles, inline titles and custom headers.

### 5.3 Navigation model

| Situation | Pattern |
|---|---|
| Drill into detail (game → stats, player → history) | Push |
| Create or edit something (log session, edit player) | Sheet (`.large` detent), with Cancel and Save in its header |
| Quick choice (pick sport, pick visibility) | Sheet (`.medium` detent) with a list of options |
| Live scoring a game | Full-screen cover. No tab bar, explicit Finish |
| Confirm a destructive action | Confirmation dialog |
| Never | A sheet on top of a sheet, or a push inside a sheet more than one level deep |

Tabs: Home · Team · Record (centre) · Train · Player. The centre button always opens the "What are you logging?" choice: Game, Training or Workout.

---

## 6. Components

### 6.1 Headers

**Top-level tab screens:** avatar (40pt) + name in `headline` + sports in `caption`, with a trailing settings icon. No title bar.

**Pushed screens:** back chevron (no "Back" text), `headline` title centred, optional single trailing action in accent text.

**Sheets (Strava pattern):** leading capsule button in `surfaceRaised` ("Cancel" or "Resume"), title in `headline` centred. No trailing save, because the save lives in the bottom action bar.

### 6.2 Buttons

| Type | Style | Use |
|---|---|---|
| Primary | `accent` fill, `onAccent` text, 17 semibold, capsule, 56pt | The one main action on a screen |
| Secondary | Transparent fill, 1pt `textPrimary` border, `textPrimary` text | Alternative actions |
| Tertiary | `accent` text only, with optional chevron | "View in Measure", "View calendar" |
| Destructive | Transparent fill, 1pt `danger` border, `danger` text | "Discard activity", "Delete player" |
| Compact | Primary or secondary styles at 36pt high, 15 semibold | Inline actions like "Log session" |

- The primary button is always last and lowest on a form, full width in the bottom action bar.
- Put the destructive button above the primary, separated by 16pt, never side by side.
- Pressed state: scale 0.97 and `accentPressed`, with a light haptic.

### 6.3 Form fields

Taken from Strava's save screen:

- Full width, 56pt high, `surface` fill (or transparent), 1pt `border`, 12pt radius.
- Optional leading icon (20pt SF Symbol, `textSecondary`), then the value or placeholder in `body`.
- Placeholder in `textSecondary`. Value in `textPrimary`.
- Select fields have a trailing `chevron.down` and open a medium sheet.
- Add fields have a trailing `plus`.
- The field label sits above the field in `headline`, with 8pt gap. Helper text sits below in `subhead`/`textSecondary`.
- Focused: border becomes `accent`, 1.5pt. Error: border becomes `danger`, with a helper line explaining the fix.
- Text areas: same style, minimum 120pt high, with a lock icon for private notes.

### 6.4 Toggles, checkboxes and chips

- Checkbox: 26pt rounded square (6pt radius), 1.5pt `textPrimary` border. Checked = `accent` fill with an `onAccent` tick. Sits at the trailing edge of a row with a `body` title and `subhead` helper text.
- Toggle: iOS standard, tinted `accent`.
- Filter chips (All / AFL / Netball): 32pt capsule. Selected = `textPrimary` fill with `bg` text. Unselected = 1pt `border` outline with `textSecondary` text. Full words only, never initials.

### 6.5 Stat block

The core building block of ScorX.

```
Label       (caption, textSecondary)
10:52       (stat, textPrimary, tabular)
```

- Use 2 to 4 per row in an equal-width grid. Never more than 4.
- At most one value per card may be in `accent`, for a PB or the headline result.
- The default stat sets for each session type live in the product spec (Game: goals, disposals, tackles. Run: time, pace, vs best).

### 6.6 Activity card (feed item)

Full width, no border, separated from the next card by an 8pt `bgSunken` band.

1. Meta row: 32pt icon tile (session-type style) + date and source in `caption` + overflow menu.
2. Title in `section` (e.g. "Round 8 vs Wests", "2km run").
3. Stat block row.
4. Visual: a trend bar, quarter breakdown or ground map. The latest result is in `accent`, history in `surfaceRaised`.
5. Footer: context in `caption` on the left, tertiary link on the right.

### 6.7 Week calendar

- 7 columns, weekday letter (`micro`) above a 36pt day cell (8pt radius).
- Day cells are styled by session type (section 2.4). Today gets a 1.5pt `textPrimary` outline.
- Below the cells: a summary row of three stat blocks (Games, Training, Workouts), each with a small swatch.
- "View calendar" as a tertiary link in the section header.

### 6.8 Empty states

Always pair the empty fact with the next action, never an apology.

- Title in `headline`: "Nothing logged today".
- Supporting line in `subhead`: the date or a hint.
- Compact primary button: "Log session".

### 6.9 Tab bar

- `bg` background with a 0.5pt `divider` on top. No blur.
- Icons: SF Symbols, regular weight, 24pt. The selected tab uses the filled variant in `accent`, with its label in `accent`. Unselected tabs are `textSecondary`.
- Record button: 56pt `accent` circle with a `plus` in `onAccent`. No glow and no logo.

---

## 7. Icons, imagery and motion

- **Icons:** SF Symbols only, regular weight, outline style. Use filled symbols only for selected states. Sizes are 20pt inline, 24pt in the tab bar and 28pt maximum.
- **Photos:** player avatars are circular. No stock photography in the app.
- **Motion:**
  - Standard transition is 0.25s ease-out. Spring only for the record button and achievement moments.
  - PB or achievement: a short scale-and-glow on the stat (0.4s) with a success haptic. This is the only celebratory animation.
- **Haptics:** light impact on primary taps, selection feedback on chips and steppers, success on save.

---

## 8. Writing

- **Plain and short.** Write for a parent on a sideline: "Log session", "Save game", "Add player".
- **Sentence case.** No exclamation marks in interface text ("Add gear", not "Add new gear!").
- **Buttons start with a verb**, 1–3 words.
- **Errors say what happened and what to do:** "No connection. Your game is saved on this phone and will sync later."
- **Numbers:**
  - Always show units.
  - Times as m:ss.
  - No decimals on counting stats.

---

## 9. Accessibility and outdoor use

- **Contrast:** text must meet WCAG AA, which means 4.5:1 for body text and 3:1 for 24pt and above. `textTertiary` is never used for information someone needs.
- **Dynamic Type:** supported up to XXL. Layouts wrap rather than truncate.
- **Colour is never the only signal.** Session types always carry a label, icon or fill style.
- **Sunlight:**
  - Live-scoring screens use the light palette by default when the device is in light mode.
  - Score buttons are at least 64pt high.

---

## 10. Website (scorx.com.au)

The site uses the same tokens, so it looks like the app. It's dark by default, with light mode following the visitor's system setting.

```css
:root {
  --bg: #0B1220; --bg-sunken: #070C16; --surface: #141C2B;
  --border: #263043; --divider: #1E2738;
  --text: #EEF2F6; --text-2: #8C97AB; --text-3: #5E6A80;
  --accent: #2EE6D0; --on-accent: #0B1220; --danger: #FF5A5F;
  --radius-field: 12px; --radius-tile: 8px; --margin: 16px;
  --font: Inter, system-ui, -apple-system, sans-serif;
}
@media (prefers-color-scheme: light) {
  :root {
    --bg: #F7F8FA; --bg-sunken: #ECEFF3; --surface: #FFFFFF;
    --border: #D5DBE4; --divider: #E3E7ED;
    --text: #0B1220; --text-2: #5B6577; --text-3: #9AA3B2;
    --accent: #0FA593; --on-accent: #FFFFFF; --danger: #D92D3A;
  }
}
```

- **Blog:** body text 18px, line length 65–75 characters, headings in `section` style, links in accent.
- **Calls to action:** one primary button per page section ("Download on the App Store").
- **Real screens only:** show screenshots of the app as it actually looks, framed in a device mockup. No invented UI.

---

## 11. Screen review checklist

Run every redesigned screen through this before it ships:

- [ ] No card inside a card, and no default grouped list styling
- [ ] Exactly one primary (accent-filled) action
- [ ] Accent used for actions and the single most important number only
- [ ] No truncated text at default and XL Dynamic Type sizes
- [ ] Labels above values, with units smaller than numbers
- [ ] Header matches the pattern for its screen type (tab, pushed or sheet)
- [ ] 16pt side margins, with all spacing on the 4pt grid
- [ ] Every tap target at least 44pt
- [ ] Empty state offers a next action
- [ ] Checked in dark, light and bright-sun conditions
- [ ] Sentence case, verb-first buttons, no exclamation marks
