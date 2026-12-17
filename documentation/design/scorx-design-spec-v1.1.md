# ScorX design specification

Version 1.1 · December 2026 · revised 12 December 2026 (see “Revisions, 12 December 2026”)
Applies to: iOS app (SwiftUI) and scorx.com.au
Replaces: version 1.0
Code: `ScorX/ScorXTheme.swift` (tokens and components for this spec). The legacy `ScorX/Theme.swift` and the Stage-3 tokens in `Extensions/ColorExtensions.swift` stay until every screen has moved over.

This document is the single source of truth for how ScorX looks and behaves. Every redesigned screen should be checked against it. If a screen needs something this spec doesn't cover, add it here first, then build it.

Reference mockups: `Design/scorx-train-guided-plan-ds1.html`, `Design/scorx-program-builder-ds1.html` (toolbar "Energy: Strava-style" shows v1.1; "Spec v1.0" shows the previous version) and `Design/scorx-home-feed-ds1.html` (Home, with the 12 December revisions). Built 15 Dec 2026, awaiting Cmd+B and a device pass: `Design/scorx-gameview-ds1.html` (live game and Full time) and `Design/scorx-share-cards-ds1.html` (Share Cards carousel and configurators), see `Documentation/gameview-share-cards-restyle.md`. Proposed, not yet built (15 Dec 2026): `Design/scorx-game-history-stats-ds1.html` (Game history and the stats review of one game) and `Design/scorx-career-stats-ds1.html` (Career stats, any stat selectable; the Player tab hero gains “More stats” in `scorx-player-team-settings-ds1.html`).

---

## What changed in 1.1

Version 1.0 was calm but flat: screens read as one dark field with nothing for the eye to land on. 1.1 keeps the structure and adds energy the way Strava does: depth by going darker, colour on your data, big numbers, and one celebration.

| Area | 1.0 | 1.1 |
|---|---|---|
| Section separation | 0.5pt `divider` hairline, 8pt bands | 2pt dark line between sections, 10pt darker bands between groups (§5.1) |
| `bgSunken`, `divider` (dark) | #070C16, #1E2738 | #04070D for both: darker than `bg`, never lighter |
| Meaning of teal | Taps, and the one headline number | Taps, **your data** (charts, progress, lines) and **your current choice** (§2.3) |
| Selected chip, segment, day | Solid `textPrimary` fill | Teal outline 1.5pt, `accentText` label (§6.4) |
| Today in the week calendar | 1.5pt `textPrimary` outline | 2pt `accent` ring, teal weekday letter (§6.7) |
| Hero | `statXL` bold | One hero area per screen: `statXL` heavy plus a chart or progress (§6.10) |
| Achievement | Teal | New `achieve` amber, only for achievements (§2.5) |
| Progress bars | 6pt | 10pt, teal, grow in (§6.11) |
| Create flows | Always a sheet | Single-step = sheet; multi-step = pushed screens with a step bar (§5.3) |
| New components | | Segmented control, stepper, action menu, compact input cell, achievement badge, PB moment, trend chart, mixed-day tile, warnings |
| Motion | One scale-and-glow | Entrance motion for hero data, save celebration, PB moment (§7) |

### Revisions, 12 December 2026

Decided while restyling Home (`Design/scorx-home-feed-ds1.html`). These replace the earlier 1.1 text where they differ.

| Area | Was (1.1) | Now |
|---|---|---|
| Workout (S&C) style | Solid off-white | Off-white outline, 1.5pt (§2.4) |
| Mixed day | Off-white half fill | Diagonal line inside the teal outline (§2.4) |
| Planned sessions | Not specified | Dashed outline in the type colour: 2.5pt for a game, 1pt for training, workouts and recovery (§2.4) |
| Recovery | Not specified | Fourth intensity, rest fill with a leaf, adds 0 to load (§2.6) |
| Trend chart orientation | Better is always up (axis inverted for times) | The real number, never inverted: a falling sprint time draws a falling line (§6.12) |
| Record button | Teal + circle (the app still had the ScorX logo) | Teal + circle confirmed; replaces the logo button (§6.9) |
| Home hero | Not specified | Goal progress, ultra simple: test, current result, small chart, target (§6.18) |
| Workload | Title above the calendar | One quiet status line under the calendar (§6.18) |
| Load numbers | Not specified | Whole numbers on Home; one decimal only on Weekly Load (§8) |

### Revisions, 13 December 2026

Added for the Train redesign (`train-redesign-plan-0-foundations.md`). Nothing from 1.1 was changed except the additions below.

| Area | Added |
|---|---|
| Components | §6.19: tab and pushed headers, bottom bar, icon tile and button, list row, checkbox, tag, text field and area, bar row, goal ladder, phase strip, week strip, save celebration, toast, PB rank row |
| Chips | `ChipState.action` (§6.4) |
| Warnings | `note` style (§6.17) |
| Navigation | Pushed screens hide the system bar and keep swipe-back (§5.3) |
| Process | §12 Adopting the spec in a screen |

Added for the Player, Team and Settings redesign (`player-team-settings-redesign-plan.md`):

| Area | Change |
|---|---|
| Switching player or team | A dropdown on the header name, not a sheet (§5.3, §6.20) |
| Tab headers | A Team variant with one trailing ⋯ action menu (§6.1) |

---

## 1. Principles

1. **The numbers are the hero.** Big stats, small labels. A screen earns its place by showing a player something about their game or training at a glance. Each screen has one hero area with one big number.
2. **Teal is you; amber is your win.** Teal marks what you can tap, your own data (charts, progress, the line to your goal) and what you've selected. Amber appears only when you achieve something. Nothing else is coloured.
3. **Flat, not nested, carved not lifted.** Content sits on the page in full-width sections. Depth comes from darker lines and bands between sections, never from lighter cards. Never a card inside a card.
4. **One primary action per screen.** It is obvious, large and in the same place every time.
5. **Calm for parents, quick for kids.** Plain words, no jargon, nothing truncated, every action reachable with one thumb.

---

## 2. Colour

Dark mode is the default. Light mode follows the iOS system setting and exists mainly for sideline use in bright sun.

### 2.1 Dark palette

| Token | Hex | Use |
|---|---|---|
| `bg` | #0B1220 | Screen background and section background |
| `bgSunken` | #04070D | 10pt bands between groups of sections, behind sheets. **Changed in 1.1** (was #070C16) |
| `surface` | #141C2B | Inputs, calendar day cells, sheet header capsule |
| `surfaceRaised` | #1A2335 | Avatars, icon tiles, sheet background |
| `border` | #263043 | Input, chip and outline button borders (1pt) |
| `divider` | #04070D | 2pt lines between sections, 0.5pt lines between rows. **Changed in 1.1** (was #1E2738) |
| `textPrimary` | #EEF2F6 | Titles, values, body |
| `textSecondary` | #8C97AB | Labels, metadata, helper text |
| `textTertiary` | #5E6A80 | Disabled, empty-day numbers, chart target lines. Never for essential info |
| `accent` | #2EE6D0 | Primary buttons, links, active tab, record button, your data, selection |
| `accentPressed` | #22C7B4 | Pressed state of accent elements |
| `accentText` | #2EE6D0 | Teal text (same as `accent` in dark) |
| `onAccent` | #0B1220 | Text and icons on accent fills |
| `achieve` | #FFB547 | Achievement fills: PB badge, medal, rays, gold rank. **New in 1.1** |
| `achieveText` | #FFB547 | Achievement numbers and text (e.g. PB count). **New in 1.1** |
| `onAchieve` | #0B1220 | Text and icons on `achieve` fills. **New in 1.1** |
| `danger` | #FF5A5F | Destructive actions only (discard, delete) |

### 2.2 Light palette

| Token | Hex |
|---|---|
| `bg` | #F7F8FA |
| `bgSunken` | #E6EAF0 (**changed in 1.1**, was #ECEFF3) |
| `surface` | #FFFFFF |
| `surfaceRaised` | #EEF1F5 |
| `border` | #D5DBE4 |
| `divider` | #E3E7ED |
| `textPrimary` | #0B1220 |
| `textSecondary` | #5B6577 |
| `textTertiary` | #9AA3B2 |
| `accent` | #0FA593 (fills, outlines, chart lines, calendar squares only) |
| `accentText` | #0B7F72 (all teal text, links, active tab icon and label) |
| `onAccent` | #0B1220 (navy text on teal fills) |
| `achieve` | #F5A524 (fills only) |
| `achieveText` | #A15C00 (all amber text) |
| `onAchieve` | #0B1220 |
| `danger` | #D92D3A |

Light mode mirrors the dark structure: 2pt `divider` lines between sections and `bgSunken` bands between groups.

Contrast (WCAG):

| Pair | Ratio | Verdict |
|---|---|---|
| Bright teal #2EE6D0 on white | 1.6:1 | Fails. Never use in light mode |
| `accent` #0FA593 on white | 3.1:1 | Passes for fills, outlines and chart lines only (3:1). Not for text |
| `accentText` #0B7F72 on white | 4.9:1 | Passes for all text |
| White on `accent` #0FA593 | 3.1:1 | Fails for button labels. Don't use |
| Navy `onAccent` on `accent` #0FA593 | 6.1:1 | Passes. Use for every button label |
| `achieveText` #FFB547 on `bg` #0B1220 | 10.7:1 | Passes |
| Navy `onAchieve` on `achieve` #F5A524 | 9.2:1 | Passes |
| `achieveText` #A15C00 on white (`bg` #F7F8FA) | 5.2:1 (4.9:1) | Passes for all text |
| Amber #F5A524 on white | 2.0:1 | Fails for text. Fills only, always with navy text on top |

### 2.3 Rules

- **Teal means you.** Use it for: things you can tap (primary button, links, active tab, record button); your data (chart lines and fills, progress bars, the step bar, the line joining your goals, the latest result); and your current choice (selected chip, segment, day, phase). Nothing else.
- **Amber means you achieved something.** Use it only for: the "New PB" badge, the PB moment screen (medal, rays, gold rank), the PB count, a goal hit at check-in, and streaks or milestones. Never for warnings, never for lines or charts, never as decoration. At most one amber element per screen outside the PB moment. **Feeds are the exception (13 Dec 2026):** in a scrolling feed it is at most one per item.
- Off-white (`textPrimary`), teal and amber are the only bright colours on screen. No orange, purple or extra category colours.
- **Welcome screen exception (14 Dec 2026):** the first onboarding screen may set the brand promise (“Grow your Game”) in 44pt heavy `accentText`. Nowhere else.
- Never put teal text on a teal-tinted background. Never put body paragraphs in teal or amber.
- No colour washes or gradients behind content. The only gradient allowed is the faint `accent` fill under a trend chart line (§6.12).
- `danger` appears only on destructive actions, never as decoration.
- **Warnings have no colour.** A warning is a `warn` icon and one line of text with a one-tap fix ("Wednesday has no exercises · Add"), in `textPrimary`. Colour is never the only signal.
- Swapping the brand accent means changing `accent`, `accentPressed`, `accentText` and `onAccent` only. Alternative tested: Volt #C6F432 with `onAccent` #0B1220.

### 2.4 Session types (one accent only)

Session types are told apart by fill and outline, always paired with a label or icon:

| Type | Style |
|---|---|
| Game | Solid `accent` |
| Training | `accent` outline, 1.5pt, transparent fill |
| Workout (S&C) | `textPrimary` (off-white) outline, 1.5pt, transparent fill. **Changed 12 Dec 2026** (was solid off-white) |
| Mixed (e.g. Skills + S&C on one day) | 1.5pt `accent` outline with a 2pt `textSecondary` line from top-right to bottom-left, transparent fill. **Changed 12 Dec 2026** |
| Recovery | `surface` (the rest fill) with a `leaf` icon in `textSecondary`. Adds nothing to load (§2.6). **New 12 Dec 2026** |
| Nothing logged | `surface` |

Planned (not yet done) sessions and future days. **New 12 Dec 2026:**

| Type | Style |
|---|---|
| Planned game (fixture) | `accent` dashed outline, **2.5pt** |
| Planned training | `accent` dashed outline, **1pt** |
| Planned workout | `textPrimary` dashed outline, 1pt |
| Planned recovery | `textPrimary` dashed outline, 1pt, with the `leaf` icon |
| Empty future day | `border` solid outline, 1.5pt |

- The line weight tells a planned game from planned training; the icon confirms it. When a game and a training are planned on the same day, the calendar square shows the game; both appear in the feed.
- Training and workouts are both outlines, told apart by colour (teal or off-white) and always by an icon or label.

### 2.5 Achievement colour

`achieve` is the only warm colour in ScorX. It exists so that a PB or a goal hit looks different from everything else on screen. If it starts appearing on ordinary content it stops meaning anything, so check every use against the list in §2.3.


### 2.6 Recovery and load (new 12 Dec 2026)

Recovery is the **fourth intensity**, not a new session type: Light · Normal · Intense · **Recovery**. It has no colour or legend button of its own.

- **Load weight 0.** Light 0.5, Normal 1, Intense 1.5, Recovery 0. A recovery session never changes load totals, the Load column or the workload line.
- It still shows: on the calendar (rest fill + leaf), in the feed with “· no load” in the meta line, and in session counts (week headers, legend counts, “5 sessions this week”).
- **Planning:** in the guided plan week, a day cycles Skills → S&C → Both → Recovery → Rest. A recovery day counts as the week's rest day. The day after a game gets a quiet note with a one-tap fix: “Sun is the day after your game. Easy movement helps you bounce back, and recovery adds nothing to your load. **Make Sun recovery**”. If that day is S&C it is a warning (§6.17) instead.
- **Doing it:** Today shows “Recovery”, one line (“Keep it easy: you should be able to talk the whole time”), a short checklist with times, and one **Done** button, with “Recovery adds nothing to your weekly load” under it. No sets, weights or timer.
- **Logging:** the log sheet's How hard segment includes Recovery, with the hint “Recovery shows on your calendar but adds nothing to your load.”
- **Honesty checks** (neutral, §6.17, the athlete decides): over 45 minutes, the log sheet says “An hour is more than recovery usually is. **Count it as training**”. If an Apple Watch merge's heart rate says the session was hard, ask “That looked harder than recovery. Count it as training?” Until then it stays at 0.
- The Home workload line in the “needs rest” state offers “make tomorrow recovery” and opens the plan with Recovery set.

---

## 3. Typography

iOS: SF Pro (system font) with Dynamic Type. Web: Inter, falling back to the system UI font. No condensed or custom display face: big numbers get their character from weight and tight tracking.
Stats use tabular (monospaced) digits so numbers don't jump as they change.

| Style | Size / weight | Use |
|---|---|---|
| `statHero` | 56 / heavy, tabular, tracking −0.03em | PB moment result only. **New in 1.1** |
| `statXL` | 34 / heavy, tabular, tracking −0.02em | The one hero number on a screen, live score. **Heavy in 1.1** (was bold) |
| `title` | 28 / bold | Screen titles (only on top-level screens and flow steps) |
| `section` | 22 / bold | Section headings, the goal text in a hero area |
| `stat` | 24 / semibold, tabular | Stats in stat blocks |
| `headline` | 17 / semibold | Card titles, field labels, row titles |
| `body` | 17 / regular | Body text, field values |
| `subhead` | 15 / regular | Secondary lines, helper text |
| `caption` | 13 / regular | Stat labels, metadata, tab labels |
| `micro` | 11 / medium | Calendar weekday letters, chart axis labels |

### Rules

- At most three type sizes in any one section.
- **One `statXL` per screen.** It sits in the hero area (§6.10).
- **Labels sit above values.** Label in `caption` and `textSecondary`, value in `stat` and `textPrimary`.
- Units are smaller than the number: "5:26" in `stat`, "/km" in `caption`. With `statXL`, the unit is 17 semibold.
- Sentence case everywhere: "Save activity", not "Save Activity".
- **Nothing is ever truncated with "…".** Shorten the copy, wrap to two lines, or redesign.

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
| Compact input cell (tables only) | 44pt. **New in 1.1** |
| Chip height | 32pt |
| Segmented control | 44pt track, 36pt segments. **New in 1.1** |
| Section line | 2pt `divider`. **New in 1.1** |
| Group band | 10pt `bgSunken`. **Changed in 1.1** (was 8pt) |
| Row line | 0.5pt `divider`, inset 16pt from the leading edge |
| Progress bar | 10pt (hero and stat bars), 4pt (step bar). **New in 1.1** |
| Tab bar height | 49pt, plus safe area |
| Record button | 56pt circle, raised 12pt above tab bar |

| Shape | Radius |
|---|---|
| Buttons, chips, toggles, segments, badges | Capsule (fully rounded) |
| Inputs, selects, text areas, phase tiles | 12pt |
| Calendar day cells, icon tiles | 8pt |
| Sheets | 20pt top corners |
| Sections, lists, activity cards | 0 (they run edge to edge) |

---

## 5. Layout

### 5.1 Page structure

1. Header: avatar or back control, title, at most one trailing icon or action.
2. Optional step bar (multi-step flows only, §6.11).
3. Content as full-width sections on `bg`, each with 16pt side padding.
4. **Every section ends on a 2pt `divider` line.** Between unrelated groups (e.g. the hero and today's session, or the weekly summary and the feed) use a 10pt `bgSunken` band instead of the line. Never a line and a band together, and nothing after the last section.
5. Rows inside a section are separated by 0.5pt `divider` lines, inset 16pt.
6. A sticky bottom action bar holds the primary action on forms and flows.

Depth always goes down (darker lines and bands), never up (lighter cards). Sections never get a `surface` background.

### 5.2 Nesting rules

- **One level of container, maximum.** An input can sit in a section. A section never sits in a card, and a card never sits in a card.
- Don't use SwiftUI's default `.insetGrouped` lists. Use `ScrollView` + `LazyVStack` with custom section and row views, or `List` with `.listStyle(.plain)`, `.scrollContentBackground(.hidden)` and custom row backgrounds and separators.
- No default grey grouped backgrounds, no system-blue tint, and no mismatched navigation bar materials. Set `.toolbarBackground(bg)` and `.tint(accent)` once, at the root.
- Every screen uses the same header pattern (§6.1). No mix of large titles, inline titles and custom headers.

### 5.3 Navigation model

| Situation | Pattern |
|---|---|
| Drill into detail (game → stats, player → history) | Push |
| Create or edit something in **one step** (log session, edit player, add a metric) | Sheet (`.large` detent), Cancel capsule in its header, save in the bottom bar |
| Create something in **several steps** (a plan, a program) | Pushed screens with a step bar and a back chevron. Each step can open its own sheets (pickers, dates). Ends on a saved screen with the save celebration (§7). **New in 1.1** |
| Switch the player or team a screen is showing | Header dropdown (§6.20). **13 Dec 2026** |
| Quick choice (pick sport, pick visibility) | Sheet (`.medium` detent) with a list of options |
| Actions on one item (⋯) | Action menu (§6.15) |
| Live scoring a game | Full-screen cover. No tab bar, explicit Finish |
| Confirm a destructive action | Confirmation dialog |
| Never | A sheet on top of a sheet, or a push inside a sheet more than one level deep |

Rule of thumb: single-step = sheet, multi-step = pushed screens with a `StepBar`, never a sheet over a sheet. A pushed screen draws its own header (`ScorXNavHeader`) with the system bar hidden; edge swipe-back still works.

Tabs: Home · Team · Record (centre) · Train · Player. The centre button always opens the "What are you logging?" choice: Game, Training or Workout.

---

## 6. Components

### 6.1 Headers

**Top-level tab screens:** avatar (44pt) + name in `headline` + sports in `caption`, with at most one trailing icon. No title bar. When there is more than one player or team, the name is a dropdown (§6.20).

| Tab | Leading | Name / second line | Trailing |
|---|---|---|---|
| Player | Player photo or initials | Player name / sports | Settings gear |
| Train | Player photo or initials | Player name / "Train · sport" | None |
| Team | Team badge (sport badge in team colours) | Team name / "Sport · 18 players" | ⋯, opens the team action menu (§6.15): edit, import, and the destructive "Delete team" at the bottom |

**Pushed screens:** back chevron (no "Back" text), `headline` title centred with an optional `caption` subtitle ("Step 2 of 3"), optional single trailing action in `accentText`.

**Sheets (Strava pattern):** leading capsule button in `surface` ("Cancel" or "Close"), so it shows on the `surfaceRaised` sheet. Title in `headline` centred. No trailing save, because the save lives in the bottom action bar. **Corrected in 1.1** (1.0 said `surfaceRaised`, which is invisible on the sheet).

### 6.2 Buttons

| Type | Style | Use |
|---|---|---|
| Primary | `accent` fill, `onAccent` text, 17 semibold, capsule, 56pt | The one main action on a screen |
| Secondary | Transparent fill, 1pt `textPrimary` border, `textPrimary` text | Alternative actions |
| Tertiary | `accentText` text only, with optional chevron | "View in Measure", "View calendar" |
| Destructive | Transparent fill, 1pt `danger` border, `danger` text | "Discard activity", "Remove exercise" |
| Compact | Primary or secondary styles at 36pt high, 15 semibold | Inline actions like "Log session" |

- The primary button is always last and lowest on a form, full width in the bottom action bar. A secondary sits above it ("Save for later" above "Save and schedule").
- Put the destructive button above the primary, separated by 16pt, never side by side.
- Pressed state: scale 0.97 and `accentPressed`, with a light haptic.
- **Not ready yet (14 Dec 2026):** `ScorXShelfButton` is grey (`surfaceRaised`), names what is missing and stays tappable so it can jump there. Used by game setup and onboarding, with `ScorXRadio` and `ScorXSwatchRow` (team colours).

### 6.3 Form fields

- Full width, 56pt high, `surface` fill (or transparent), 1pt `border`, 12pt radius.
- Optional leading icon (20pt SF Symbol, `textSecondary`), then the value or placeholder in `body`.
- Placeholder in `textSecondary`. Value in `textPrimary`.
- Select fields have a trailing `chevron.down` and open a medium sheet.
- Add fields have a trailing `plus`.
- The field label sits above the field in `headline` (or `caption` in dense forms), with 8pt gap. Helper text sits below in `subhead`/`textSecondary`.
- Focused: border becomes `accent`, 1.5pt. Error: border becomes `danger`, with a helper line explaining the fix.
- Text areas: same style, minimum 120pt high, with a lock icon for private notes.

**Compact input cell (new in 1.1).** For tables where several values must fit on screen, such as sets × reps: 44pt high, 12pt radius, `surface` fill, 1pt `border`, value centred in 17 semibold tabular, unit in `caption` beside it. Focus as above. Only inside tables; single fields stay 56pt.

### 6.4 Toggles, checkboxes, chips and segments

- **Checkbox:** 26pt rounded square (6pt radius), 1.5pt `textPrimary` border. Checked = `accent` fill with an `onAccent` tick (or the pick order number). Sits at the trailing edge of a row.
- **Toggle:** iOS standard, tinted `accent`.
- **Filter chips:** 32pt capsule. Unselected = 1pt `border` outline, `textSecondary` text. **Selected = 1.5pt `accent` outline, `accentText` text, transparent fill** (changed in 1.1). In multi-select chips, a selected chip also leads with a 16pt checkmark. When a limit is reached, the remaining chips show in `textTertiary` and a `caption` line says how to free a slot ("3 of 3 selected. Remove one to pick another."). Full words only, never initials.
- **Action chip (13 Dec 2026):** `ChipState.action`, a "+ Change" chip: 1pt `border` outline, `accentText` text, a leading `plus`.
- **Secondary chip state:** where a chip set has two kinds of selection (strengths and work-ons), the second kind uses a 1.5pt dashed `accent` outline, and both carry a small text label.
- **Segmented control (new in 1.1):** capsule track, 44pt high, `surface` fill, 1pt `border`, 4pt padding. Segments are 36pt capsules in `subhead`. Selected segment = 1.5pt `accent` outline, `accentText` text, semibold. Two or three segments only; more than three becomes chips.
- **Day picker:** seven 44pt capsules in a row, same selected style as chips.

### 6.5 Stat block

The core building block of ScorX.

```
Label       (caption, textSecondary)
10:52       (stat, textPrimary, tabular)
```

- Use 2 to 4 per row in an equal-width grid. Never more than 4.
- Emphasis: a stat value may be `accentText` (the headline result or the latest value) or `achieveText` (a count of achievements, such as PBs this sprint). At most one emphasised value per section.

### 6.6 Activity card (feed item)

Full width, no border, separated from the next card by a 10pt `bgSunken` band.

1. Meta row: 32pt icon tile (session-type style) + date and source in `caption` + overflow menu.
2. Title in `section` (e.g. "Round 8 vs Wests", "2km run").
3. Stat block row.
4. Visual: a trend chart (§6.12), quarter breakdown or ground map. Your data is `accent`, history in `surfaceRaised`.
5. Footer: context in `caption` on the left, tertiary link on the right.

### 6.7 Week calendar

- 7 columns, weekday letter (`micro`) above a 36pt day cell (8pt radius).
- Day cells are styled by session type (§2.4), including the mixed-day tile, recovery and the planned dashes.
- **Today keeps its own fill and gets a 2pt `accent` ring, offset 3pt; its weekday letter is `accentText`, semibold** (changed in 1.1). Days already done show a tick.
- Below the cells: a summary row of three stat blocks (Games, Training, Workouts), each with a small swatch.
- "View calendar" as a tertiary link in the section header.

### 6.8 Empty states

Always pair the empty fact with the next action, never an apology.

- Title in `headline`: "Nothing logged today".
- Supporting line in `subhead`: the date or a hint.
- Compact primary button: "Log session".

### 6.9 Tab bar

- `bg` background with a 0.5pt `divider` on top. No blur.
- Icons: SF Symbols, regular weight, 24pt. The selected tab uses the filled variant in `accentText`, with its label in `accentText`. Unselected tabs are `textSecondary`.
- Record button: 56pt `accent` circle with a `plus` in `onAccent`. No glow and no logo. **Confirmed 12 Dec 2026:** this replaces the ScorX logo button the app used (decision of 13 Nov 2026).

### 6.10 Hero area (new in 1.1)

Each screen has at most one hero area: the thing the screen is about (the sprint goal on Train, the result on a check-in, sets a week on a program review, the start date on a saved screen).

- It's a normal section on `bg`: no wash, no card, no border.
- It holds the screen's one `statXL` value in `accentText` (unit 17 semibold), with a `subhead` line beside or below it ("now · target 3.30 s").
- It may add one visual: a trend chart (§6.12) or a 10pt progress bar (§6.11), not both.
- The goal or title in a hero area may use `section` (22 bold).
- Its number rises in on first appearance (§7).
- On Home the hero is cut down further: no subhead line and no progress bar (§6.18).

### 6.11 Progress

- **Progress bar:** 10pt high, capsule ends, `surfaceRaised` track, `accent` fill. Grows from the leading edge on first appearance.
- **Category bars** (e.g. sets per week by category): label (`subhead`) · 10pt bar · value (`subhead` semibold, tabular, trailing). Bars grow in one after another, 70ms apart.
- **Step bar:** for multi-step flows, directly under the header. One 4pt capsule segment per step, 4pt gaps; done and current steps `accent`, later steps `surfaceRaised`.
- **Goal ladder line:** the vertical line joining stacked goals (dream → year → sprint) is 2pt `accent` at 70% opacity.

### 6.12 Trend chart (new in 1.1)

For a measured value over time (a test result, a stat average). Built with Swift Charts.

- Height about 96pt, full content width.
- Line: 2.5pt `accent`, rounded joins. Area under it: `accent` from 28% opacity at the line to 0% at the baseline.
- Latest value: 4pt `accent` dot with an 8pt halo at 25%.
- Target: 1pt dashed `textTertiary` rule across the chart, labelled at the trailing end in `micro` ("3.30 s").
- Projection to the target date: 2pt dotted `accent` line at 70% from the latest value to the target on the end date.
- Orientation: the chart shows the real number, never an inverted axis. Higher values are higher on the chart, so a falling sprint time draws a falling line, which reads as progress for a time. The target line and the teal colour show which way is good (decided 2026-12-12).
- Axis: only a baseline in `divider` and two or three `micro` labels (start, a milestone, end date). No gridlines.
- The line draws in over 1.1s on first appearance; the area and dot fade in after it.
- VoiceOver reads one summary sentence ("20 m sprint times, falling from 3.49 to 3.38 s. Target 3.30 s by Sat 13 Feb.").

### 6.13 Stepper (new in 1.1)

For a small whole number (program length in weeks). A 56pt field row: a 40pt round `surfaceRaised` button with `minus` on the left, the value centred in `stat` with its unit in `caption`, and a 40pt `plus` button on the right. Selection haptic on each change. Buttons disable at the limits.

### 6.14 Achievement badge (new in 1.1)

- 24pt capsule, `achieve` fill, `onAchieve` text in 13 semibold, leading 14pt `trophy` icon: "New PB".
- Sits at the trailing edge of a row, before the chevron.
- Pops in on first appearance (spring, 0.5s).
- Basic tier sees the badge; the detail behind it may be Premium (see the product spec).

### 6.15 Action menu (new in 1.1)

For the actions on one item (an exercise in the day editor).

- A `⋯` icon button (44pt target) at the trailing edge of the item's header.
- Opens a `.medium` sheet with the sheet header (§6.1) and a list of rows: icon tile, `headline` title, `subhead` helper ("Superset with…", "Replace exercise", "Reorder").
- The destructive action is never a row: it's a full-width destructive button at the bottom, 16pt below the list.

### 6.16 PB moment (new in 1.1)

A pushed screen shown after a PB is logged (and from the Personal bests row). The one place amber is allowed to dominate.

- Top area on `bgSunken`: a 76pt `achieve` disc with a 34pt `trophy` in `onAchieve` and a 6pt `achieve` halo at 25%, inside 11 short `achieve` rays (3 × 18pt) fanned around it, leaving the bottom open.
- Below: exercise and measure in `subhead` `textSecondary`, "New PB" in `section`, the result in `statHero` with its unit in 22 semibold, the improvement in `subhead` semibold `accentText` ("+7.5 kg on your best"), the date in `caption`.
- Then a section listing the top three, each led by a 36pt round rank: 1 = `achieve` fill, 2 = `surfaceRaised` with a 1.5pt `textSecondary` ring, 3 = `surfaceRaised`.
- Bottom bar: "Done" (secondary) above "Share PB card" (primary).
- If the athlete's tier doesn't include PB detail, show the medal, "New PB", the exercise and date, and a neutral lock line explaining what Premium adds. Primary = "Done", secondary = "See Premium". Never show the weight in a teaser.
- ScorX never suggests a weight; this screen only shows what was logged.

### 6.17 Warnings (new in 1.1)

A row in the section it relates to: 20pt `warn` icon in `textPrimary`, one line of `subhead` text saying what's wrong, and a trailing tertiary link that fixes it ("Add", "Name it"). No colour, no box, no banner.

**Note style (13 Dec 2026):** `WarningRow(style: .note, icon:)` is the quiet variant for a suggestion rather than a problem ("Make Sun recovery"): `leaf` by default, `textSecondary` text, the same one-tap fix link.

---

### 6.18 Home (new 12 Dec 2026)

Mockup: `Design/scorx-home-feed-ds1.html`. Top to bottom:

1. **Tab header** (§6.1): avatar, name and sports, settings gear.
2. **Goal hero**, ultra simple: the 12-month goal, when set, as one small line above the test name (13 Dec 2026); the test name (`headline`), the current result as the screen's one `statXL` in `accentText` with its unit, and on the trailing side a small trend chart (about 96 × 32pt, §6.12 rules) above “Target” (`caption`) and the target value. Nothing else: no eyebrow, no “now, from…” line, no progress bar, no days to go or retest date. The detail is in the plan, one tap away. With several tests in a goal, Home shows the first. The chart is hidden under two results; a “Check in” button replaces the target when a check-in is due; an older yes/no sprint shows its goal text and days left.
   - **No goal:** one row, “Train with a purpose” (`headline`) and a compact primary button “Set a goal”.
3. **Workload section** (normal section, 2pt line above):
   - Sport chips (only with 2+ sports) with the month in `caption` at the trailing end of the same row. No title above the calendar.
   - The calendar, collapsed to this week with a chevron to open the scrolling months (13 Dec 2026), with its Load column in whole numbers.
   - **Workload status line:** one `caption` line under the calendar that opens Weekly Load. In range: a small `accent` dot and “**Growing your game** · load in your range”. Out of range: the `warn` icon (neutral, §6.17) and “**Growth needs rest** · make tomorrow recovery” or “**Growth needs work** · add a session this week”. It states what to do, never a bare number.
   - “Show in feed” and the three legend toggles (teal outline when on).
4. 10pt band, then the **timeline**: next game (planned dash), planned sessions, today's empty state, then items, with pinned week headers. Items are separated by 2pt lines; weeks by bands. Game scores are 28pt heavy, so the goal is the only 34pt number.

### 6.19 Components added for Train and the builder (13 Dec 2026)

Built in `ScorXTheme.swift`; previews in `ScorXThemePreviews.swift`. Sizes are on the 4pt grid (`Size.*`). Mockups: `Design/scorx-train-guided-plan-ds1.html`, `Design/scorx-program-builder-ds1.html`. Every component below skips its entrance motion under Reduce Motion.

- **Tab header (`ScorXTabHeader`):** 44pt avatar circle (`surfaceRaised`, initials in `headline` when there is no photo), name in `headline`, sports line in `caption` `textSecondary`, settings icon button at the trailing edge.
- **Pushed header (`ScorXNavHeader`):** 52pt minimum, `bg`. 44pt back button with `chevron.left`, no "Back" text (VoiceOver says "Back"). Title centred in `headline`; optional subtitle in `micro` (for example "Step 2 of 3"). One trailing text action in `accentText`; disabled it is `textTertiary`. Use with `.scorxPushedScreen()`, which hides the system bar and keeps swipe-back.
- **Bottom bar (`ScorXBottomBar`):** sticky, `bg`, 2pt `divider` line on top, 16pt padding. The primary button, with an optional secondary above or below, uses `ScorXButtonStyle`. Used as `.safeAreaInset(edge: .bottom)` content.
- **Readable width:** `.scorxReadableWidth()` caps content at 600pt and centres it (iPad). Lines and bands stop at that width too.
- **Icon tile (`ScorXIconTile`):** 36pt (28pt small), 8pt radius, `surface` fill, SF Symbol in `textSecondary` or short text. With a `session` it draws a `SessionSwatch` (which now takes an `icon`, drawn at 0.42 of the size when there is no label and the type is not recovery or mixed).
- **Icon button (`ScorXIconButton`):** 36pt `surfaceRaised` circle inside a 44pt tap target. Always has a VoiceOver label.
- **List row (`ScorXListRow`):** 64pt minimum (48pt dense), 16pt side padding, optional lead, `headline` title, `subhead` subtitle in `textSecondary`, trailing view, chevron. `isOff` greys the title. The caller puts a `RowDivider` between rows.
- **Checkbox (`ScorXCheckbox`):** see §6.4: 26pt, 6pt radius. A display only; the row around it is the button. Selection haptic; VoiceOver value "Selected".
- **Tag (`ScorXTag`):** 24pt capsule, `micro` text, 1pt `border` outline. Accent style = `accent` outline and `accentText`.
- **Text field (`ScorXTextField`):** 56pt minimum, `surface` fill, 1pt `border`; focus 1.5pt `accent`; error 1.5pt `danger` with a `caption` line below. Optional leading icon and trailing unit.
- **Text area (`ScorXTextArea`):** 120pt minimum, same fill and focus as the field, placeholder in `textSecondary`, lock icon at the bottom trailing corner when private.
- **Bar row (`ScorXBarRow`):** label (96pt, `subhead`), 10pt `ScorXProgressBar`, value in `textSecondary`. Stagger the grow by 70ms per row.
- **Goal ladder (`GoalLadder`, `GoalRung`):** rungs are joined by a 2pt `accent` line at 70% through the tile centres. A rung has a 36pt tile, a `micro` caption, a `headline` text and optional hero content. A ghost rung has a dashed `border` tile and `textSecondary` text. A tappable rung shows a chevron and reads "double tap to change".
- **Phase strip (`ScorXPhaseStrip`):** segments are 52pt high, 4pt apart, width proportional to weeks + 2.2. Name in `micro` semibold, weeks below. The active phase has a 1.5pt `accent` outline and `accentText` name. Static when there is no selection handler.
- **Week strip (`WeekStrip`):** seven `WeekDayCell`s, optionally the three `StatBlock` counts (Games, Training, Workouts) under them.
- **Save celebration (`SaveCelebration`):** 72pt `accent` tick that pops in (`Motion.pop`), 18 small squares in `accent` and `textPrimary` bursting outward for 1.1s, the title, then the hero value. Success haptic. Reduce Motion: final state, no burst.
- **Toast (`ScorXToast`, `.scorxToast`):** `textPrimary` capsule with `bg` text, at the bottom, for 2.6s, announced to VoiceOver.
- **PB rank row (`PBRankRow`):** 28pt rank disc: 1 = `achieve` fill with `onAchieve`, 2 = `surfaceRaised` with a ring, 3 = `surfaceRaised`. Value in `stat`; the first value is `achieveText`.

**Live game and Share Cards components (15 Dec 2026).** Screen-specific, so they live beside their screens rather than in `ScorXTheme.swift`; all use only `Palette`, `Font.ss*`, `Space`, `Size` and the components above. Details and file map: `Documentation/gameview-share-cards-restyle.md`.

- **Score plate (`SpecScorePlate`):** 64pt tall (64pt wide with two scoring columns, equal width with three), `surface` fill, 1pt `border`, 12pt radius, count in `stat`. Tap flashes a 1.5pt `accent` outline; when scoring is off it is transparent with `textTertiary` text.
- **Action button (`SpecActionButton`):** 64pt, label left, tabular count right (`textTertiary` at 0, `textPrimary` above). Negative actions lead with a minus, never red. Team recording uses the 56pt `SpecTeamCountButton`.
- **Player chip (`SpecPlayerChip`):** the 32pt chip with the selected outline, but bench players read in `textTertiary` and stay tappable.
- **Margin chart (`SpecMarginChart`):** the §6.12 trend chart on a `MarginWormSeries`: stepped line, dashed "Level" rule at zero, period ticks, latest-value dot.
- **Game bottom bar (`SpecGameBottomBar`):** 4pt period-progress line on the 2pt divider, clock left (`micro` label, `stat` time), one 168pt button right that follows the clock, a tertiary link below it.
- **Preview stage (`SpecPreviewStage`), config bar (`SpecCardConfigBar`), design tag (`SpecDesignTag`):** the card on a `bgSunken` stage (dims with a spinner while rendering); "Save to Photos" above "Share"; an outline Free / Premium tag (never amber).

### 6.20 Header dropdown (13 Dec 2026)

Switches who or what a tab is showing: the player on Player and Train, the team on Team.

- A native SwiftUI `Menu`, so it looks and reads like the system. No custom popover.
- The trigger is the avatar, name and second line only, with a 12pt `chevron.down` in `textSecondary` after the name. The trailing icon stays a separate button outside the menu.
- One row per choice: name, sport as the subtitle, a `checkmark` on the current one.
- Below a divider, one add action: "Add player" or "Create team". At a tier limit it stays visible and opens the limit message.
- With only one choice there is still a dropdown (and chevron) if it holds an add action.
- VoiceOver: "Connor Mitchell, AFL and Basketball. Switch player."

## 7. Icons, imagery and motion

- **Icons:** SF Symbols only, regular weight, outline style. Use filled symbols only for selected states. Sizes are 20pt inline, 24pt in the tab bar and 28pt maximum (34pt inside the PB medal).
- **Photos:** player avatars are circular. No stock photography in the app.
- **Motion:**
  - Standard transition is 0.25s ease-out.
  - **Entrance motion for your data (new in 1.1):** on a screen's first appearance, progress bars grow (0.8s), trend lines draw (1.1s) and the hero number rises 8pt into place (0.6s). Only on first appearance, never on every re-render.
  - **Save celebration (new in 1.1):** finishing a multi-step create (a plan, a program) shows the saved screen with a 72pt `accent` tick that pops (scale and glow, 0.4s), about 18 small `accent` and `textPrimary` squares bursting out from it (1.1s), and the start date as the hero number. One per flow.
  - **Achievement:** the PB moment (§6.16): medal springs in, rays extend one after another, then the result rises. The achievement badge pops in. Success haptic.
  - Spring only for the record button, badges and achievement moments.
  - **Reduce Motion:** when it's on, show everything in its final state with no movement (bursts and rays are not shown at all).
- **Haptics:** light impact on primary taps, selection feedback on chips, segments and steppers, success on save and on a PB.

---

## 8. Writing

- **Plain and short.** Write for a parent on a sideline: "Log session", "Save game", "Add player".
- **Sentence case.** No exclamation marks in interface text ("Add gear", not "Add new gear!").
- **Buttons start with a verb**, 1–3 words.
- **Errors and warnings say what happened and what to do:** "No connection. Your game is saved on this phone and will sync later."
- **Numbers:**
  - Always show units.
  - Times as m:ss.
  - No decimals on counting stats.
  - Load: whole numbers on Home (calendar Load column); one decimal only on Weekly Load.

---

## 9. Accessibility and outdoor use

- **Contrast:** text must meet WCAG AA, which means 4.5:1 for body text and 3:1 for 24pt and above. `textTertiary` is never used for information someone needs.
- **Dynamic Type:** supported up to XXL. Layouts wrap rather than truncate.
- **Colour is never the only signal.** Session types carry a label, icon or fill style; selection carries an outline and (in multi-select) a checkmark; achievements carry a trophy icon and words; warnings carry an icon and words.
- **Charts** have a one-sentence accessibility summary.
- **Reduce Motion** is respected everywhere (§7).
- **Sunlight:**
  - Live-scoring screens use the light palette by default when the device is in light mode.
  - Score buttons are at least 64pt high.

---

## 10. Website (scorx.com.au)

The site uses the same tokens, so it looks like the app. It's dark by default, with light mode following the visitor's system setting.

```css
:root {
  --bg: #0B1220; --bg-sunken: #04070D; --surface: #141C2B; --surface-raised: #1A2335;
  --border: #263043; --divider: #04070D;
  --text: #EEF2F6; --text-2: #8C97AB; --text-3: #5E6A80;
  --accent: #2EE6D0; --accent-text: #2EE6D0; --on-accent: #0B1220;
  --achieve: #FFB547; --achieve-text: #FFB547; --on-achieve: #0B1220;
  --danger: #FF5A5F;
  --radius-field: 12px; --radius-tile: 8px; --margin: 16px;
  --section-line: 2px; --band: 10px;
  --font: Inter, system-ui, -apple-system, sans-serif;
}
@media (prefers-color-scheme: light) {
  :root {
    --bg: #F7F8FA; --bg-sunken: #E6EAF0; --surface: #FFFFFF; --surface-raised: #EEF1F5;
    --border: #D5DBE4; --divider: #E3E7ED;
    --text: #0B1220; --text-2: #5B6577; --text-3: #9AA3B2;
    --accent: #0FA593; --accent-text: #0B7F72; --on-accent: #0B1220;
    --achieve: #F5A524; --achieve-text: #A15C00; --on-achieve: #0B1220;
    --danger: #D92D3A;
  }
}
```

- **Blog:** body text 18px, line length 65–75 characters, headings in `section` style, links in `accent-text`.
- **Calls to action:** one primary button per page section ("Download on the App Store").
- **Real screens only:** show screenshots of the app as it actually looks, framed in a device mockup. No invented UI.

---

## 11. Screen review checklist

Run every redesigned screen through this before it ships:

- [ ] No card inside a card, no default grouped list styling, no lighter section backgrounds
- [ ] Every section ends on a 2pt dark line or a 10pt band (never both)
- [ ] Exactly one primary (accent-filled) action. **Exception (D30, 13 Dec 2026):** on a guided Train day with both Skills and S&C, Today shows two equal-weight buttons, "Start skills" and "Start S&C" (both the same style); when one part is done the other becomes the single primary. Reference screen for the guided flow and Today: the guided Train (`Documentation/train-guided-plan.md`).
- [ ] Teal only on taps, your data and your current choice
- [ ] Amber only on an achievement, and at most one outside the PB moment
- [ ] One hero area with one `statXL` number, no colour wash
- [ ] Selected chips, segments and days are teal outlines
- [ ] No truncated text at default and XL Dynamic Type sizes
- [ ] Labels above values, with units smaller than numbers
- [ ] Header matches the pattern for its screen type (tab, pushed, sheet); multi-step flows have a step bar
- [ ] 16pt side margins, with all spacing on the 4pt grid
- [ ] Every tap target at least 44pt
- [ ] Empty state offers a next action; warnings offer a one-tap fix
- [ ] Entrance motion plays once and is skipped with Reduce Motion
- [ ] Checked in dark, light and bright-sun conditions
- [ ] Sentence case, verb-first buttons, no exclamation marks
- [ ] Session types, planned dashes and recovery follow §2.4; recovery adds nothing to load
- [ ] Charts show the real number (no inverted axis)

---

## 12. Adopting the spec in a screen (13 Dec 2026)

1. **Opt in per screen, not app-wide.** Apply `.scorxAppearance()` once at the root of each redesigned screen, never on `MainTabView` or the app root (that would restyle Home).
2. **Light and dark come free.** `Palette` is adaptive. Never hard-code a mode. Every `#Preview` ships a dark and a light variant.
3. **Never mix systems in one screen.** No `Color.turq/navy/surface/mid`, `ScorXColors`, `Theme.swift` or `ColorExtensions` tokens, and no legacy components, inside a redesigned screen. It may push or present a legacy screen until that one migrates.
4. **Navigation (§5.3).** One step = sheet with `SheetHeader`, `.scorxSheet()` and a bottom bar. Several steps = pushed screens with `ScorXNavHeader` and `StepBar`; a step may open its own sheet; never a sheet over a sheet. Pick lists = `.medium` sheet. Destructive confirm = `confirmationDialog`.
5. **iPad.** Wrap scroll content in `.scorxReadableWidth()`.
6. **Previews.** Pure components need no environment. Screens use `PreviewContainer` and inject every service they read.
7. **Data.** Read the database with `Task.detached`, guard `databaseManager.isReady`, and gate tiers with the specific `canX()` method.
8. **Checklist.** Run §11 on every screen before reporting.
