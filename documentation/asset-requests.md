# Asset requests: owner capture checklist

## 0. 17 Dec 2026: Website redesign: new app screenshots (WP6)

Why: the site is moving to the app's v1.1 design (`documentation/design/website-redesign-plan.md`, decision 3 and WP6). Every app screenshot on the live site shows the old UI (teal gradient screens, the old Home menu, the pre-v1.1 Train and Team tabs). A restyled site on old screenshots looks inconsistent, so the old files stay as known debt until the files below arrive. Sections 1 to 3 further down (capture rules, inventory, new feature slots) still apply; where they say "Dark mode", this section agrees, with one exception (R1).

How this list was built: every `<img>` and CSS `url()` reference to `images/` in the built pages (root `*.html`, `sports/*`, `card/`, `match/`, `go/`, `blog/`, `_includes`, `_layouts`) and `_posts/` was checked, then each image was opened. 26 distinct captures replace 28 existing app-screenshot files, in three priorities. Generated cards, photos and icons are listed in sections 0.4 and 0.5.

### 0.1 Rules for every capture in this section

- **Device:** iPhone 6.3 in (iPhone 16 Pro class), portrait, **1179 x 2556 PNG**. This is larger than the 800 x 1731 the site uses and the 1170 x 2532 in section 1; 1170 x 2532 from a 6.1 in simulator is acceptable if 1179 x 2556 isn't available. iPad: 13 in or 11 in portrait, **2048 x 2732 PNG** (what the site uses now; 2064 x 2752 is fine).
- **Mode:** dark, app v1.1 design. R1 is the only capture that also needs light.
- **Demo data:** as in section 1 (Alex M., age 13, AFL, "Demo Hawks U14", first names only, 9:41, full battery and signal, no keyboard, no debug banner). The old shots show "Tim" and "Tim Stoddard"; replace that persona everywhere.
- **No device frames, no padding.** Keep the status bar and home indicator; `.x-device` draws the frame.
- **Save as** the file name in the table, in the owner's PNG form. The extension in the table is what the site references today; see 0.6 for the format change.
- One capture can feed several files. "Files" lists every name to write the same capture to.

### 0.2 P1: home page and the both-modes pair

| # | Screen to open | State to set up | Mode | Device and target size | Save as (files) | Pages updated (section) |
|---|---|---|---|---|---|---|
| R1 | **Home tab** (greeting, "Next game" or "No Games Scheduled" card, Last Game card with 27-20 score, season-form chart, New Game and New Training Session buttons, tab bar) | Alex M. profile. Schedule one game for the weekend so the card is not empty, and keep one finished game so Last Game, "4 clearances" and the season-form line show. Same account, same data, same time (9:41), same scroll position in both modes. Take the dark shot, switch Settings > Appearance to Light (or iOS Appearance), take the light shot with nothing else changed. | **Dark AND light** | iPhone, 1179 x 2556 | `images/newhomelandingdark.webp`, `images/newhomelandinglight.webp` | `index.html` (".x-modes": "Dark for night games. Light for the sideline sun."), `features.html` (same section) |
| R2 | **Setup New Game**, sport grid | AFL selected (highlighted), 4 quarters, "Ready to set up your Australian Football game" button visible. | Dark | iPhone, 1179 x 2556 | `images/setup.webp` | `index.html` ("Share at the siren" trio), `download.html` (4-screen strip), `how-it-works.html` (step 1 "Download ScorX & Create Your First Team") |
| R3 | **Live Game**, top of screen | AFL game running at about 00:09 in Q1, timer, Pause, scoreboard with Goals and Behinds, Player Actions list below. Select no player. | Dark | iPhone, 1179 x 2556 | `images/game.webp` | `index.html` ("Share at the siren"), `coaches.html` ("Record Every Game. Attribute Every Action."), `features.html` ("Live Game Scoring"), `download.html`, `how-it-works.html` (step 3 "Record Scores & Player Actions in Real-Time") |
| R4 | **Game Statistics** | A finished or paused game (Q4) with the Game Summary card, the Score Advantage line chart and the Quarters Breakdown row all on screen. At least 4 lead changes so the chart has shape. | Dark | iPhone, 1179 x 2556 | `images/livestats1.webp` | `index.html` ("Share at the siren"), `features.html` ("Charts and Game Stats") |
| R5 | **Train tab > Measure** | The empty-entry form: Speed (10m, 40m Sprint), Power (Standing Jump Height), Endurance (2km Run), Strength (Max Pushups, Max Squat), Save Session visible. Metric/Imperial toggle on Metric. This is the form, not the chart (the chart is A-01). | Dark | iPhone, 1179 x 2556 | `images/measureview.webp` | `index.html` (season story, Train shot), `athletes.html` (3 places: "Measure where you are", "14 athleticism metrics", "age and sex benchmarks"), `train.html` ("See your fitness move over time" plus its two hero references), `training-program-app.html` (2 hero references) |
| R6 | **Drill editor** | "Australian Football Drill 2" open, Full Oval field, 2 cones, 2 players and a ball placed, Phase 1, Save Drill button visible. | Dark | iPhone, 1179 x 2556 | `images/drillcreator.png` | `index.html` (season story, Train shot 2), `train.html` ("Watch it, then do it") |

Also P1 on the home page, already specified in section 3: **A-01** (`images/train/measure-chart-goal.webp`, home slot "Then work on what the numbers show") and **A-04** (`images/train/development-plan.webp`). These slots are commented out in `index.html` today and the stopgaps above stand in for them. Capture them in the v1.1 design in the same session as R1 to R6.

### 0.3 P2 and P3: everything else

| # | Screen to open | State to set up | Device and target size | Save as (files) | Pages updated (section) |
|---|---|---|---|---|---|
| **P2** | | | | | |
| R7 | **Live Game, scrolled to the action grid** | Individual toggle selected, player "#5 Alex" chosen, Positive/Negative columns with Goal, Behind, Mark Inside 50, Disposal, Clearance, Tackle and the others visible, all counts 0 or low. | iPhone, 1179 x 2556 | `images/stats.webp`, `images/gameviewindividual.webp` | `features.html` ("Stat Recording"), `download.html`, `athletes.html` ("The activity timeline") |
| R8 | **Train tab** (Train segment) | Alex M. profile, Training Goal card with a goal set, Running Drills (10m Sprint, Standing Jump Height with Start and Record), Training Drills section. Remove the old "Complete Baseline Assessment" lock banner state if v1.1 no longer shows it. | iPhone, 1179 x 2556 | `images/traintabview.webp` | `athletes.html` ("A training focus with the evidence attached"), `coaches.html` ("Test Your Squad"), `features.html` ("Your Training, Built From Your Game"), `train.html` ("Test your running, your way") |
| R9 | **Game History** | List with at least 3 games, filter chips All Players / All Sports / All Teams, Complete badges, scores and Stats buttons. Dates within the last 6 months. | iPhone, 1179 x 2556 | `images/gamehistoryview.webp` | `athletes.html` ("A complete record of every game played"), `coaches.html` ("Complete Game History. Season After Season."), `features.html` ("Game History and Season Stats") |
| R10 | **Player Career Statistics** | Alex M. selected, Australian Football filter, All Teams, the stat tile grid below (Games Played, Goal, Behind, Mark Inside 50) with at least 6 seasons-worth of numbers. | iPhone, 1179 x 2556 | `images/careerstatsview.webp` | `athletes.html` ("Recommendations that hold steady long enough to work"), `how-it-works.html` (step 4 "View Statistics & Export Data") |
| R11 | **Player tab (profile)** | Alex M., initials avatar (no photo), Profile card with Date of birth (2013), Teams list with Demo Hawks U14, Games list, Game History row. | iPhone, 1179 x 2556 | `images/Playertabview.webp` | `athletes.html` (no longer used there) |
| R12 | **Game Final Summary** | A just-finished AFL game: Full Time state, score card, "Share Match Result" button, Locker Room, Create Player Cards, Player Reflections, Activity Chart, Score Advantage rows. | iPhone, 1179 x 2556 | `images/gamefinalsummary.webp` | `athletes.html` ("Season Narratives & exportable reports") |
| R13 | **Team tab, Roster** | Roster segment, "Demo Hawks U14" selected, All / On field / Bench filters, a short player list (first names only), Game History row. | iPhone, 1179 x 2556 | `images/Teamtabview.webp` | `coaches.html` ("Team & Roster Management") |
| R14 | **Team tab, Coach Tools** | Coach Tools segment: My Coach Code, Player Analytics, Team Insights and Training, Upcoming, Play Library, Drill Library, Training Sessions, Recent Activity. | iPhone, 1179 x 2556 | `images/teamtabcoach.png` | `coaches.html` ("Plays and Drills") |
| R15 | **My session (Training Session editor)** | Session titled "My session" with an Envelope drill (15 min) and a Rotation (20 min, 20m Sprint and Shuttle Sprints), Edit Session, Record Session, Export PDF visible. | iPhone, 1179 x 2556 | `images/sessioneditor.png` | `coaches.html` ("Training Sessions and Run Session"), `train.html` ("Build a session, run it, record how it went") |
| R16 | **Play editor** | "Forward Play 1" open, forward-line tokens placed (FF, RFP, LFP, CHF and so on), Phase 1, zoom set to Forward, Save Play visible. | iPhone, 1179 x 2556 | `images/playcreator.png` | `train.html` ("Watch it, then do it") |
| R17 | **Home menu list** (if v1.1 still has the old launcher list: Player Setup, Team Management, Activity Manager, New Game, Game History, View Statistics, Career Statistics) | If the v1.1 app no longer has this screen, capture the nearest equivalent entry point for starting a game and tell the agent; `how-it-works.html` step 2 is "Select Your Sport & Start Scoring". | iPhone, 1179 x 2556 | `images/home.webp` | `download.html` (4-screen strip), `how-it-works.html` (step 2) |
| R18 | **Team tab, Coach live game** | AFL game in Q1 at 00:03, Pause and Next, the large GOA / BEH / PTS scoreboard for both teams, "Capture Game Moments", Player Actions with Individual/Team toggle. | iPhone, 1179 x 2556 | `images/Gametime.webp` | `coaches.html` ("Game Day: Live Scoring & Stats") |
| R19 | **iPad: Coach Features, team triage** | Current Game / Season View / Trends control on Current Game, Data Coverage at a believable level (not 0%) and 6 or more players with a mix of statuses. | iPad portrait, 2048 x 2732 | `images/ipad/dashboard_ipad.png` | `coaches.html` (2 places: "Post-Game Triage Dashboard", "Post-Game: Know What to Work On Next") |
| R20 | **iPad: Plan Mode, Step 1 of 2** | "Plan Your Lineup": every on-field AFL position filled with a first name, interchange rows, Unassigned list. | iPad portrait, 2048 x 2732 | `images/ipad/lineup_ipad.png` | `coaches.html` ("iPad Team Mode"), `features.html` ("iPad Team Mode") |
| R21 | **iPad: Plan Mode, Step 2 of 2** | "Configure Statistics": Stats Granularity on By Player, most Activities To Track chips selected, Start Game button visible. | iPad portrait, 2048 x 2732 | `images/ipad/gameplan_ipad.png` | `coaches.html` ("iPad Team Mode") |
| R22 | **Share Cards, Final Score Card** | Final Score Cards open, Broadcast layout, score 27-20 (4.3 v 3.2), team logos placeholders, Save and Share buttons visible. | iPhone, 1179 x 2556 | `images/finalscorecardgenerator.webp` | `features.html` ("Player Cards and Share Cards"), `final-score-graphic.html` (hero and "What goes on a final score graphic"), `sports-graphic-generator.html` ("Final score graphics") |
| R23 | **Share Cards, Player Card** | Alex M., Scouting Report type, ScorX style, preview showing 5 stat rows (Clearance, Goal and so on), no photo. | iPhone, 1179 x 2556 | `images/newplayercard.webp` | `athletes.html` ("Cards worth sending to the group chat"), `player-stat-graphic.html` (hero and "What goes on a player stat graphic"), `sports-graphic-generator.html` ("Player stat graphics") |
| **P3** | | | | | |
| R24 | **Share Cards menu** | Team Logos, Game Results (Final Score Cards), Stats Overview (Team, Attacking, Midfield, Defence), Players section starting. | iPhone, 1179 x 2556 | `images/Game Card Creator.webp` (the file name has spaces; keep it) | `sports-graphic-generator.html` ("One menu, every graphic") |
| R25 | **Share Cards, Team Stats Chart** | Stats Chart tab selected, quarter-by-quarter scoring lines for 4 stats, Save and Share visible. | iPhone, 1179 x 2556 | `images/teamstatschartcard.webp` | `sports-graphic-generator.html` ("Team stat graphics") |
| R26 | **Select Card Statistics** | Alex M., Scoring and Midfield groups open, "4 of 6 selected", Create Player Card button. | iPhone, 1179 x 2556 | `images/playerstatscardsetup.webp` | `sports-graphic-generator.html` ("Pick the stats that tell the story") |

Count: P1 6 captures (R1 to R6, 7 files because R1 is a dark and light pair), P2 17 captures (R7 to R23), P3 3 captures (R24 to R26). R3, R7 and R18 are the same app screen at different scroll or mode, so the owner can shoot R3, R7 and R18 in one sitting.

### 0.4 Generated card images (app output, lower priority)

These are produced by the app's Share Cards, not screenshots. Re-export them from the v1.1 app after R22 and R23 are settled.

| File | Size now | Where used | What to produce |
|---|---|---|---|
| `images/card/hero-card.jpg` | 1080 x 1920 | `index.html` hero (and its preload tag): "Full Time, AFL Round 12, Bayside Bulldogs 84 (13.6) def. Northcote Hawks 61 (9.7)" | A fresh Full Time card, same fictional teams and score, exported from the app in the v1.1 style. Keep 1080 x 1920 and the name. Do this one first in this table: it is the home page hero and the largest image above the fold. |
| `images/card/rail-afl.jpg`, `rail-basketball.jpg`, `rail-netball.jpg`, `rail-soccer.jpg` | 548 x 1660 each | Loaded by `js/card/render-split-rail.js` for the Share Card renderer (not placed as visible page images) | Check only. If the app's v1.1 Split Rail template changed, re-export the four side rails; otherwise leave. |
| `images/newplayercard.webp`, `finalscorecardgenerator.webp`, `teamstatschartcard.webp` | see R22, R23, R25 | These are phone screenshots of the card editor, so they are in the table above, not here | |

### 0.5 Not requested

- **Photos:** `images/phone_screen_game_card.jpg` (1200 x 630, the default Open Graph image from `_layouts/default.html` and `index.html`) is a photo of a netball team with a phone in hand showing an old player card; the card on the phone is tiny and not worth reshooting. `bakery_stop_after_game`, `drive_home_back_seat`, `kitchen_bench_season_chat`, `team_huddle_before_run`, `winter_morning_kitchen`, `habits-coaches-notice` (blog) and `afl_handball_practice` are photos. Leave them.
- **Icons, logos, badges:** `Card.png`, `favicon*.png`, `brand/*`, `app-store-badge.svg`, `qr-app-store.svg`, `qr-code.png`. Not app screenshots.
- **Unreferenced old screenshots:** `NewHomeLanding.png`, `home.png`, `home_1_3.png`, `game_1_3.png`, `gameview*.png`, `homelandinglight.png`, `locker room view.png`, `newsettingsview.png`, `playercardconfig.png`, `playercardtemplate.png`, `teamstats.png`, `gameplayerreflection.png`, `gamefinalsummary.png`, `gameviewindividual.png` (png), `images/hero.webp`, `images/ipad/home_ipad.png` (5.9 MB), `coachfeatures_ipad.png`, `gamescore_ipad.png`. No built page references them. They stay in the repo for now; WP7 can delete any still unused.
- **Missing images (referenced but not in `images/`):** only in comments or commented front matter, so no live page has a broken image. (1) `_posts/2026-12-05-why-i-built-scorx.md` wants `backyard_cones_notebook.jpg` and `.webp` (1200 x 630 photo). (2) `_posts/2026-12-05-how-to-encourage-your-child-in-sport.md` wants `club_car_park_walk.jpg` and `.webp` (1200 x 630 photo). (3) Commented slots in `index.html`, `athletes.html`, `coaches.html`, `train.html` and `training-program-app.html` point to 16 files under `images/train/` and `images/features/`; these are the A-xx slots in section 3. There is also no `images/social-preview.png` yet.

Section 3 slots that sit under pages in the redesign, with the priority to use for the v1.1 session:

| File | Slot | Page and section | Priority here |
|---|---|---|---|
| `images/train/measure-chart-goal.webp` | A-01 | `index.html`, `train.html`, `athletes.html` | **P1** (home) |
| `images/train/development-plan.webp` | A-04 | `index.html`, `train.html`, `athletes.html` | **P1** (home) |
| `images/train/set-goal.webp`, `development-plan-drills.webp` | A-03, A-05 | `athletes.html` | P2 |
| `images/train/run-drills-tiers.webp`, `run-session.webp`, `ai-recommendations.webp` | A-12, A-11, A-14 | `train.html`, `coaches.html` | P2 |
| `images/train/training-program-hub.webp`, `program-builder-basics.webp`, `program-day-editor.webp`, `program-review.webp`, `workout-logger-superset.webp`, `workout-pb-finish.webp` | A-36 to A-41 | `train.html`, `training-program-app.html`, `athletes.html` | P2 |
| `images/train/coach-assign-drill.webp`, `team-results.webp` | A-16, A-17 | `coaches.html` | P2 |
| `images/features/ipad-magnet-board.webp`, `team-import.webp`, `voice-recording.webp` | A-24, A-19, A-18 | `coaches.html` | P2 |

### 0.6 How WP6 finishes once the files arrive

1. Owner drops the PNGs into `images/` (or a scratch folder) using the file names above; R1 as a dark and light pair.
2. Convert every phone and iPad capture to WebP with Python PIL: quality 82, width capped at 1179 (never upscale), height scaled in proportion. Replace in place under the same base name. The `.png` files in the table (`drillcreator`, `playcreator`, `sessioneditor`, `teamtabcoach`, and the three `images/ipad/*` files) become `.webp`, which is the one HTML change: update their `src`, `width` and `height` in `index.html`, `train.html`, `coaches.html` and `features.html`. Every file that is already `.webp` keeps its name and needs no HTML edit except updated `width` and `height` attributes (800 x 1731 becomes 1179 x 2556, so check the `<img>` attributes and the `.x-device` aspect ratio).
3. Regenerate `images/card/hero-card.jpg` from the v1.1 Full Time export if supplied (JPEG, 1080 x 1920).
4. Create `images/social-preview.png` (1200 x 630) on the new palette (`#0B1220` background, Inter, the `.brand-wordmark` mark from `images/brand/scorx-mark-on-dark.png`, one R1 screenshot). Replace the default Open Graph image in `_layouts/default.html` and `index.html` (currently `phone_screen_game_card.jpg`) with it, and add a 1200 x 630 `twitter-card` copy if the pages reference one.
5. Run the Playwright check (plan section 6), re-view `index.html` and `features.html` at 375, 768 and 1280 px in both modes, and check that no `.x-device` crops the new aspect ratio.
6. Delete any old `.png` or `.webp` this replaces only after the check passes.

---

Source: `documentation/website-scope-implementation-plan.md` (sections 0 and 2, WP-3 to WP-6 and WP-8) and section 6 of the gap review. Features are limited to those `documentation/app-facts.md` marks as released. Tiers come from `app-facts.md` and `pricing.json`.

Agents building the pages must not mock up app UI. Each slot below is a planned `<!-- ASSET NEEDED: A-xx ... -->` comment. Until the file exists the section stays text-only.

---

## 1. Capture rules (apply to every asset)

**Demo data.** Use a fictional junior athlete and squad. No real children's names, faces, photos, team logos or club names.
- Athlete: "Alex M.", age 13 (Under 14), AFL, Ruck/Midfield. Initials only if the screen allows. Don't use a photo; leave the avatar as the default.
- Team: "Demo Hawks U14" (or similar, nothing that matches a real club). Squad names: generic first names only, no surnames (the existing iPad shots already use Ben, Clinton, Evan and so on; that is fine).
- Account: a Premium (trial) account so Premium screens render, plus a Free account where a tier lock is the point of the shot (A-02 and A-12 say which).
- Dates: use plausible dates within the last 6 months.
- Status bar: 9:41, full battery, full signal (Xcode simulator, or `xcrun simctl status_bar`).
- Appearance: Dark mode (matches every existing shot). Metric units (SI). Australian locale.
- No debug banners, no keyboard showing, no personal email visible in Settings.

**Devices and sizes.**

| Device | Capture at | Website export |
|---|---|---|
| iPhone (6.1 in class) | 1170 x 2532 PNG (2x of the 390 x 844 layout) | `.webp`, 800 x 1731, quality 82 (matches the existing `*.webp` shots). Keep the full-size PNG in the owner's archive. |
| iPad (11 or 13 in) | 2048 x 2732 PNG, portrait | `.webp`, 1200 px wide, quality 82. Landscape is fine for Team Mode: 2732 x 2048, export 1600 px wide. |
| Screen recording | Simulator or device at native resolution | `.mp4` H.264, max 1080 px on the long edge, 15 to 30 s, under 5 MB, no audio unless the row says so. Also supply a `-poster.webp` still (first useful frame). |

**Naming.** Lower-case, hyphens, no spaces. Train assets go in `images/train/`, everything else in `images/features/`. Don't add device frames or padding: the `.x-shot` component draws the frame. Keep the status bar and home indicator.

**Priority.** P0 = needed for the P0 pages (`train.html`, `index.html`, `athletes.html`, `coaches.html`) to ship screenshot-led. P1 = strengthens the page and can follow. P2 = nice to have.

---

## 2. Inventory: what already exists

I opened each image. Findings first, then the table.

Findings that change the plan:
- `images/measureview.webp` shows the **Measure input form** (10m Sprint, 40m Sprint, Standing Jump Height, 2km Run, Max Pushups, Max Squat, empty fields, Save Session). It does **not** show a trend chart or goal line. It fits "log results" but not "trend chart, goal line". A-01 is therefore P0.
- `images/reference/train-measure-combined.html` (mentioned in the plan) is not in this branch. Don't rely on it.
- `images/drillcreator.png` and `playcreator.png` show the **editors** (AFL oval, tokens, Phase 1, Save Drill/Save Play), not an animation during playback. They work as stopgaps for the Drill and Play Library sections; A-08 and A-09 replace them.
- The Train-tab shots show the profile "Tim, Ruck, Age 23", an adult demo profile. Fine for features, not for junior-athlete storytelling. Prefer the new Alex M. captures where a slot says "athlete".

| Existing file | Shows | Fills slot | Notes |
|---|---|---|---|
| `images/measureview.webp` (800x1731) | Measure tab input form with Speed, Power, Endurance and Strength metrics | `train.html` Measure, "log results" (stopgap); `athletes.html` walkthrough step 1 | No chart or goal line. Keep until A-01 lands. |
| `images/traintabview.webp` (800x1731) | Train tab: Training Goal card, Running Drills (10m Sprint, Standing Jump Height, Start and Record), Training Drills | `train.html` Run drills (stopgap); `coaches.html` Test your squad (stopgap) | Shows the "Complete Baseline Assessment" banner. |
| `images/drillcreator.png` (1170x2532) | Drill editor, full AFL oval, Cone/Player/Ball, Phase 1, Save Drill | `train.html` Drill library (stopgap); `index.html` season story Train shot 2 (stopgap) | Replace with A-08. |
| `images/playcreator.png` (1170x2532) | Play editor, forward-line positions, Phase 1, Save Play | `train.html` Play library (stopgap) | Replace with A-09. |
| `images/sessioneditor.png` (1170x2532) | "My session": Envelope drill, Rotation (20m Sprint, Shuttle Sprints), Edit Session, Record Session, Export PDF | `train.html` Training sessions (fills the editor slot, so A-15 is only P2); `coaches.html` Plan your training | Run Session itself is still missing (A-11). Export PDF is Premium. |
| `images/teamtabcoach.png` (1170x2532) | Coach Tools: My Coach Code, Player Analytics, Team Insights and Training, Play Library, Drill Library, Training Sessions | `coaches.html` Plan your training (hub shot) | |
| `images/ipad/lineup_ipad.png` (2048x2732) | Plan Mode, "Step 1 of 2: Plan Your Lineup", on-field positions and interchange | `coaches.html` iPad Team Mode (lineup planning); `features.html` iPad Team Mode | A lineup list, not a magnet board. See A-24. |
| `images/ipad/gameplan_ipad.png` (2048x2732) | Plan Mode, "Step 2 of 2: Configure Statistics" | `coaches.html` iPad Team Mode (game plan) | |
| `images/ipad/gamescore_ipad.png` (2048x2732) | Live scoring on iPad, per-player stat buttons | `features.html` iPad Team Mode | |
| `images/ipad/coachfeatures_ipad.png` (2048x2732) | Coach Features: My Teams, My Coach Code, Player Analytics, recent activity | `coaches.html` (iPad coach hub) | |
| `images/ipad/dashboard_ipad.png` (2048x2732) | Team triage: Current Game / Season View / Trends, data coverage, player status | `coaches.html` "What to work on this week" (post-game triage) | |
| `images/ipad/home_ipad.png` (2048x2732, 5.9 MB) | iPad launcher: Score, Review, Train, Measure and menu rows | No planned slot | Compress to webp before any use. |
| `images/playercardconfig.png`, `playercardtemplate.png` (1170x2532) | Player card configurator: Card Type, Style, Size, measurements, preview, Save/Share | `features.html` Share Cards (partial) | Shows the configurator (Premium), not the Share Cards carousel. See A-20. |
| `images/Game Card Creator.webp`, `images/finalscorecardgenerator.webp` (800x1731) | Share Cards menu: Team Logos, Game Results, Stats Overview | `features.html` Share Cards (partial) | |
| `images/playerstatscardsetup.webp`, `images/careerstatsview.webp` (800x1731) | Select Card Statistics; Player Career Statistics card builder | `features.html` Share Cards (partial) | |
| `images/newsettingsview.png` (1170x2532) | Settings: Account, "I'm a coach" toggle, Notifications, Appearance, Units, iCloud Sync | Optional iCloud Sync mention | |
| `images/hero.webp`, `game.webp`, `livestats1.webp`, `gameview*.png`, `Teamtabview.webp`, `Playertabview.webp`, `stats.webp`, `gamehistoryview.webp` and similar | Score and Track screens already used on the site | Existing pages | No new slot. |

Gaps after this inventory: no Measure trend chart, Create Metric sheet, goal-setting sheet, Development Plan, BHAG, benchmarking, animator playback, Run Session, voice recording, team import, Share Cards carousel, AI recommendations, drill assignment or team results, game pack export/import, magnet board, screen recordings or icon set.

---

## 3. Missing assets

File names are relative to the repo root. "Page and section" names the slot the other agents are building.

### 3a. Train (iPhone), `images/train/`

| ID | Device | Screen | App state to set up | File | Format | Page and section | Priority |
|---|---|---|---|---|---|---|---|
| A-01 | iPhone | Measure, metric detail with trend chart | Alex M., 40m Sprint. At least 6 results over 5 to 6 months, improving: 7.4, 7.3, 7.2, 7.1, 7.0, 6.9 s. Goal mode on with a target of 6.7 s so the **goal line** shows. Benchmark band visible if the chart shows one. | `images/train/measure-chart-goal.webp` | webp 800x1731 | `train.html` Measure (chart and goal line); `index.html` season story Train shot 1; `athletes.html` walkthrough steps 2 and 5 | **P0** |
| A-02 | iPhone | Create Metric sheet | Open the custom metric sheet from Measure. Fill in a realistic metric, for example "Kick distance", unit m, higher is better. Show the Free limit note if the app shows one. Account: Free. | `images/train/create-metric.webp` | webp 800x1731 | `train.html` Measure ("create your own metric": Free 1, Premium unlimited) | **P0** |
| A-03 | iPhone | Goal mode, set a target | The sheet or row where a target is entered for 40m Sprint (6.7 s), before saving. | `images/train/set-goal.webp` | webp 800x1731 | `athletes.html` walkthrough step 2 "set a goal"; `train.html` Measure | **P0** |
| A-04 | iPhone | Development Plan overview | Alex M. with a BHAG set (fictional, for example "Play more of every quarter"), 3 skills each with 2 drills, outcome goal and S&C goal filled in. | `images/train/development-plan.webp` | webp 800x1731 | `index.html` season story Train shot 3 (planned ASSET NEEDED slot); `athletes.html` walkthrough step 3 "plan"; `train.html` Plan | **P0** |
| A-05 | iPhone | Development Plan, one skill open | One skill (for example Kicking) expanded, showing its 2 drills. | `images/train/development-plan-drills.webp` | webp 800x1731 | `athletes.html` walkthrough step 4 "drills" | **P1** |
| A-06 | iPhone | BHAG screen | The one big player-level goal with progress. Fictional goal text. | `images/train/big-goal.webp` | webp 800x1731 | `train.html` Plan ("your big goal"); `athletes.html` | **P1** |
| A-07 | iPhone | Age and sex benchmarking | A metric (40m Sprint or 2km Run) compared with the age and sex benchmark. Benchmarking is Free. | `images/train/benchmarking.webp` | webp 800x1731 | `train.html` Measure; `features.html` Train summary | **P1** |
| A-08 | iPhone | Drill Animator, playback | An AFL drill (for example Envelope or a handball drill) paused mid-animation with players and ball visible, Phase 2 selected, playback controls showing. Use the preview, not the editor. | `images/train/drill-animator.webp` | webp 800x1731 | `train.html` Drill library; `index.html` season story Train shot 2 | **P0** (P1 if the `drillcreator.png` stopgap is accepted) |
| A-09 | iPhone | Play Animator, playback | A forward-line play paused mid-animation with movement paths visible. | `images/train/play-animator.webp` | webp 800x1731 | `train.html` Play library | **P1** |
| A-10 | iPhone | Drill Library list | 6 to 8 AFL drills, with a favourite star on 2 of them. | `images/train/drill-library.webp` | webp 800x1731 | `train.html` Drill and Play libraries (favourites, save and import) | **P1** |
| A-11 | iPhone | Run Session, mid-run | Session running with beep pacing: current drill, countdown, next drill, pause button. Use the Rotation (20m Sprint, Shuttle Sprints) so it matches `sessioneditor.png`. | `images/train/run-session.webp` | webp 800x1731 | `train.html` Training sessions; `coaches.html` Plan your training | **P0** |
| A-12 | iPhone | Run drills with the Premium lock | Run drill list with Beep Test, 800m TT and 2km TT unlocked, and the sprint and interval drills locked. Account: Free. | `images/train/run-drills-tiers.webp` | webp 800x1731 | `train.html` Run drills (Free and Premium chips) | **P1** |
| A-13 | iPhone | Record how it went | End of a session: the reflection or result screen (how it felt, notes). | `images/train/session-reflection.webp` | webp 800x1731 | `train.html` Training sessions | **P1** |
| A-14 | iPhone | AI training recommendations | A recommendation card for Alex M. after 5 games, with the refresh note if shown. Account: Premium. | `images/train/ai-recommendations.webp` | webp 800x1731 | `train.html` AI insights (Premium); `coaches.html` weekly recommendations | **P1** |
| A-15 | iPhone | Training Session editor (fuller) | Optional replacement for `sessioneditor.png`: 4 to 5 blocks (warm-up, skill drill, Rotation, run drill, cool-down) with a total time. | `images/train/session-editor.webp` | webp 800x1731 | `train.html` Training sessions | **P2** |

### 3a-2. Training Program (iPhone), `images/train/` (added 2026-12-10)

Use a Free account unless the row says Premium. Demo data: Alex M., a program called "Off-season strength" (fictional), 4 weeks, 3 training days. Weights in the shots are the athlete's own entries (ScorX never suggests one), so type plausible numbers by hand. No keyboard showing.

| ID | Device | Screen | App state to set up | File | Format | Page and section | Priority |
|---|---|---|---|---|---|---|---|
| A-36 | iPhone | Training Program screen (hub) | Train, Plan, Training Program. Show every way to get a program: build your own, add your coach's and, on an 18+ test profile, a ScorX program and an AI plan. If you capture an under-18 profile instead, the ScorX program and AI plan options must not appear. | `images/train/training-program-hub.webp` | webp 800x1731 | `train.html` Training Program | **P0** |
| A-37 | iPhone | Builder, Basics step | Step 1 of 3: program name, number of weeks, training days, Who wrote it (Me or My coach), Set by, notes. | `images/train/program-builder-basics.webp` | webp 800x1731 | `train.html` Training Program | **P1** |
| A-38 | iPhone | Builder, Your week: day editor | One training day with 4 to 5 exercise cards. One card shows a set table with + Add set and different reps per set (for example 5, 3, 1). Two cards linked as a **superset** with the coloured rail visible. | `images/train/program-day-editor.webp` | webp 800x1731 | `train.html` Training Program; `athletes.html` Build Your Own Training Program | **P0** |
| A-39 | iPhone | Builder, Review step | Step 3 of 3: week-by-week totals and the Save button. | `images/train/program-review.webp` | webp 800x1731 | `train.html` Training Program | **P1** |
| A-40 | iPhone | Workout logger with a superset block | Mid-workout: one scrolling list, a labelled superset block, sets pre-filled with the program's reps and some ticked, "last time" on each exercise, the rest timer showing if it fits. | `images/train/workout-logger-superset.webp` | webp 800x1731 | `train.html` Training Program | **P0** |
| A-41 | iPhone | PB on the finish screen | Workout finish screen after a new PB, showing the improvement only (for example "+7.5 kg"), never the absolute load. Account: Premium. | `images/train/workout-pb-finish.webp` | webp 800x1731 | `train.html` Training Program (Premium PB detail) | **P1** |

### 3b. Coaches and iPad

| ID | Device | Screen | App state to set up | File | Format | Page and section | Priority |
|---|---|---|---|---|---|---|---|
| A-16 | iPhone | Drill assignment | Coach Tools: assign a drill or fitness test to Demo Hawks U14 (3 to 4 players or the whole squad selected). | `images/train/coach-assign-drill.webp` | webp 800x1731 | `coaches.html` Test your squad | **P1** |
| A-17 | iPhone | Team results | Squad results for a run drill (2km Run or Beep Test), sorted, with benchmark markers. Generic first names. | `images/train/team-results.webp` | webp 800x1731 | `coaches.html` Test your squad | **P1** |
| A-24 | iPad | Team Mode magnet board | The magnet board with 18 player tokens on an AFL oval during lineup planning. | `images/features/ipad-magnet-board.webp` | webp 1200x1600 portrait, or 1600x1200 landscape | `coaches.html` iPad Team Mode; `features.html` iPad Team Mode | **P1** |
| A-33 | iPhone | Match invitation screen | Coach view of a match invitation with the player list, invite status and attendance. Generic first names. | `images/coaches/match-invite.webp` | webp 800x1731 | `coaches.html` Match Invitations (added by WP-9; the old image file never existed) | **P1** |
| A-34 | iPhone | Rotations | The rotation screen with playing time percentages and interchange history for a fictional game. | `images/coaches/rotations.webp` | webp 800x1731 | `coaches.html` Player Rotations and Playing Time (added by WP-9) | **P1** |
| A-35 | iPhone | Perception vs Reality | The chart comparing player self-assessment with recorded stats. Fictional players. | `images/coaches/perception-reality.webp` | webp 800x1731 | `coaches.html` Perception vs Reality (added by WP-9) | **P1** |

### 3c. Features page: voice, import, Share Cards, game packs, Share Extension

| ID | Device | Screen | App state to set up | File | Format | Page and section | Priority |
|---|---|---|---|---|---|---|---|
| A-18 | iPhone | Voice recording, listening | iOS 26 or later. AFL live scoring with voice recording active and a confirmation such as "Ben, tackle" visible. Account: Premium. | `images/features/voice-recording.webp` | webp 800x1731 | `features.html` Score (voice, Premium, iOS 26 and later); `coaches.html` | **P0** |
| A-19 | iPhone | Team import preview | Import from a PlayHQ-style `.xlsx` or `.csv`: the screen after choosing the file, showing the parsed roster (12 to 18 generic names) and the confirm button. Use a sample file you made, not a real export. | `images/features/team-import.webp` | webp 800x1731 | `features.html` Score (spreadsheet team import); `coaches.html` Import your squad | **P0** |
| A-20 | iPhone | Share Cards carousel | The carousel of cards for one game, swiped to the middle card, Share button visible. Account: Premium. | `images/features/share-cards-carousel.webp` | webp 800x1731 | `features.html` Track (Share Cards, Premium) | **P1** |
| A-21 | iPhone | Player Card library | Several card styles, with the Free style marked, to show Free and Premium. | `images/features/player-card-library.webp` | webp 800x1731 | `features.html` Track | **P2** |
| A-22 | iPhone | Game pack export and import | The export and import options for a game pack, with a fictional game. | `images/features/game-pack.webp` | webp 800x1731 | `features.html` Score (game pack export and import) | **P2** |
| A-23 | iPhone | Share Extension | The iOS share sheet from Files or Mail with ScorX as the target for a roster file. | `images/features/share-extension.webp` | webp 800x1731 | `features.html` Score (Share Extension) | **P2** |

### 3d. Screen recordings (15 to 30 s)

Record in Dark mode with the status bar set as in section 1. Show touches (Simulator: Show Touches; device: a visible touch indicator). No audio unless noted. Deliver the `.mp4` plus a poster still.

| ID | Device | What to record | File | Page and section | Priority |
|---|---|---|---|---|---|
| A-25 | iPhone | **Train walkthrough, 25 to 30 s.** Train tab, Measure, log a 40m Sprint result, see the trend chart and goal line, open the Development Plan, open one drill. | `images/train/train-walkthrough.mp4` + `train-walkthrough-poster.webp` | `train.html` hero or Measure | **P0** |
| A-26 | iPhone | **Run Session, 15 to 20 s.** Start a session, beep pacing for two drills, finish and record how it went. Audio on if the beeps are the point. | `images/train/run-session.mp4` + `run-session-poster.webp` | `train.html` Training sessions | **P1** |
| A-27 | iPhone | **Voice recording, 15 to 25 s.** Start scoring an AFL game, speak three stat calls ("Ben, tackle", "Clinton, handball", "goal, Evan") and show them logging. Audio on. iOS 26 or later. | `images/features/voice-recording.mp4` + `voice-recording-poster.webp` | `features.html` Score (voice); `coaches.html` | **P0** |
| A-28 | iPhone | **Drill Animator clips, 10 to 15 s each, 3 to 5 AFL drills.** Play each animation from the Drill Library, ending where it starts so it loops. One file per drill. These feed the **deferred `afl-drills.html`** page (WP-10), which is only built once clips exist. If the owner makes them with Remotion instead, replace this row. | `images/train/drills/<drill-slug>.mp4` + poster | `afl-drills.html` (deferred); `train.html` Drill library (optional) | **P2** |
| A-29 | iPhone | **Play Animator, 10 to 15 s.** One forward-line play, looping. | `images/train/play-animator.mp4` + poster | `train.html` Play library; `afl-drills.html` (deferred) | **P2** |
| A-30 | iPad | **Team Mode, 15 to 20 s.** Drag tokens on the magnet board to set a lineup, then move to scoring. | `images/features/ipad-team-mode.mp4` + poster | `coaches.html` iPad Team Mode | **P2** |

### 3e. Icons and App Store

| ID | Asset | Spec | Page | Priority |
|---|---|---|---|---|
| A-31 | Score / Track / Train icon set (optional upgrade) | WP-1 creates simple SVG icons at `images/icons/score.svg`, `track.svg` and `train.svg`. Only supply a designed set if the owner wants one: SVG, 24 px grid, 1.75 px stroke, brand turquoise `#00D4C4`, must not resemble the logo mark. Replace the three files in place. | `.x-pillars` on `index.html` and `features.html` | **P2** |
| A-32 | Updated App Store screenshots | Owner task, not a website slot. Refresh the store listing to show Train (Measure chart, Development Plan, Drill Animator), voice recording and iPad Team Mode. Reuse the A-01, A-04, A-08, A-18 and A-24 captures at the sizes App Store Connect requires. | App Store Connect | **P2** |

---

## 4. Slot summary by page

| Page | Section | Needs | Stopgap if missing |
|---|---|---|---|
| `train.html` | Hero or walkthrough video | A-25 | none |
| `train.html` | Measure | A-01, A-02, A-03, A-07 | `measureview.webp` (log results only) |
| `train.html` | Plan | A-04, A-06 | text only |
| `train.html` | Drill and Play libraries | A-08, A-09, A-10 | `drillcreator.png`, `playcreator.png` |
| `train.html` | Run drills | A-12 | `traintabview.webp` |
| `train.html` | Training sessions | A-11, A-13, A-15, A-26 | `sessioneditor.png` |
| `train.html` | AI insights (Premium) | A-14 | text only |
| `train.html` | Training Program | A-36, A-37, A-38, A-39, A-40, A-41 | text only (slots hidden) |
| `athletes.html` | Build Your Own Training Program | A-38 | text only |
| `index.html` | Season story, Train block | A-01 (shot 1), A-08 (shot 2), A-04 (shot 3) | `measureview.webp`, `drillcreator.png`, text only |
| `athletes.html` | Development Plan walkthrough | A-03, A-04, A-05, A-01 | `measureview.webp` for step 1; text only |
| `coaches.html` | Match invitations, rotations, Perception vs Reality | A-33, A-34, A-35 | text only (slots hidden) |
| `coaches.html` | Plan your training | `teamtabcoach.png`, `sessioneditor.png`, A-11 | existing shots |
| `coaches.html` | Test your squad | A-16, A-17 | `traintabview.webp` |
| `coaches.html` | iPad Team Mode | A-24, A-30, existing `lineup_ipad.png`, `gameplan_ipad.png` | existing iPad shots |
| `coaches.html` | Voice, import | A-18, A-19, A-27 | text only |
| `features.html` | Voice recording | A-18, A-27 | text only |
| `features.html` | Spreadsheet team import | A-19 | text only |
| `features.html` | Share Cards | A-20, A-21 | `playercardconfig.png`, `Game Card Creator.webp` |
| `features.html` | iPad Team Mode | A-24, existing `gamescore_ipad.png` | existing iPad shots |
| `features.html` | Game packs, Share Extension | A-22, A-23 | text only |
| `afl-drills.html` (deferred) | Drill clips | A-28, A-29 | page not built |

Suggested capture order for one session: A-01, A-02, A-03 and A-25 (Measure); A-04 to A-06 (Development Plan); A-08 to A-13 and A-26 (libraries and sessions); A-18 and A-27 (voice); A-19; then the coach and iPad shots.

---

## 5. Re-run after Phase 2

The slots above are planned from the plan text, before the Phase 2 pages exist. After WP-2 to WP-7 merge, collect the real slots:

```bash
grep -rn "ASSET NEEDED" --include=*.html .
```

The integrator (WP-9) reconciles that output against this list. Every slot found in the code must map to an ID above (add a new ID if an agent created a slot this list didn't predict). Any ID with no slot in the code can be dropped or moved to P2. Update file names here if an agent used a different path. Re-run again after WP-10 for the landing pages.
