# ScorX app facts for website copy

**Last verified:** 2026-11-19, by owner interview against the current App Store build. The "Athlete workouts and Training Program" section was added 2026-12-10 from the product PRD (v1.9, sections 1 and 2), the program builder design mockup and the owner's confirmation that the feature is live and the tier split is final. It was not checked against the app itself.
**Use with:** `pricing.json` (prices, limits, tier lists). If this file and `pricing.json` disagree, stop and ask the owner. Don't pick one.

This file is the only feature reference for site copy. Agents can't see the app repo, so anything not listed here is unverified: leave existing copy alone and raise it in your hand-off note.

---

## Owner decisions (2026-11-19)

| ID | Question | Answer |
|---|---|---|
| D1 | Free tier limits | **Real: 5 teams, 25 players, 20 saved games.** The site must change to match. |
| D1b | What happens at the 20-game cap | **New games are blocked.** To save another, delete a game or upgrade to Premium. The 20 is a total, not per month. |
| D2 | Train tiers | **Superseded in part by D25 (2026-12-10).** Within Train, **only AI training recommendations and the full run drill library (sprint/interval drills and custom run drills) are Premium.** Everything else in Train is Free: Development Plan, BHAG, goal mode, **age/sex benchmarking (moved from Premium to Free)**, drill and play libraries including save/import, Training Sessions and Run Session, drill assignment and team results, favourites, injury prevention programs. |
| D3a | Athleticism metrics | **14 baseline metrics**, plus custom metrics: Free 1, Premium unlimited. Replace every "10 metrics". |
| D3b | Trial scope | **Full Premium for 30 days, no card**, with no team/player/game limits during the trial. (The scope doc said the trial excluded export and limits. That was wrong.) |
| D3c | Free card wording | Keep **"One standard Player Card style"**. The full card library, Share Cards carousel, sticker cards and card configurator are Premium. |
| D4 | Released in the App Store build | **All of these: voice stat recording, PlayHQ spreadsheet import, Training Sessions + Run Session, Drill and Play Animators, Share Cards carousel, iPad Team Mode, game pack export/import, Share Extension.** Still not released (don't mention): the Home feed / Home landing. |
| D5 | Support email | **scorxapp@gmail.com** everywhere. No change. |
| D6 | Analytics | **PostHog is live in the app.** "No tracking" is false and must come off the site. Use "No ads. We never sell your data." The owner updates `privacy.html` separately; agents don't edit legal text about analytics. |
| D7 | Minimum iOS | **iOS 18.0.** Voice recording needs iOS 26 or later; say that wherever voice is mentioned. |

### Second round of owner decisions (2026-11-19)

| ID | Question | Answer |
|---|---|---|
| D8 | Voice recording tier | **Premium** (confirmed). |
| D9 | "30-day money-back guarantee" | **Remove it.** Premium is billed through the App Store, so refunds go through Apple. Say "Cancel anytime in your App Store settings." |
| D10 | Data after the trial ends or Premium stops, when over the Free limits | **Everything is kept and stays viewable (read-only).** You can't add new games, teams or players until you're under the limit or upgrade. |
| D11 | "25 players" | **25 players in total across the account**, not per team. |
| D12 | iCloud end-to-end encryption | **Unknown. Make no encryption claim.** Say "syncs through your own iCloud account" (Premium). |
| D13 | Competitor claims without a source (prices, user counts, "150+ stats", Spond "ads") | **Remove them.** Keep only qualitative differences that can be checked. |
| D14 | Racquet sports stats | Simplified game tracking **plus aces and let/stroke calls**. **Not** serve % and **not** pickleball kitchen violations. |
| D15 | Drill library scope | **AFL drills, plus running drills for every sport.** Don't promise other sports' skill drills. |
| D16 | Privacy policy | Draft a PostHog/analytics section for owner and legal review on a separate branch. It must not ship without approval. |
| D17 | `train.html` primary keyword | **Research first** (seo-strategy) before shipping. |

---

## Features by pillar

Tier: **F** = ScorX Free, **P** = ScorX Premium.

### Score
| Feature | Tier | Notes |
|---|---|---|
| Live scoring, 16 sports (10 team, 6 racquet) | F | Racquet sports: simplified game tracking plus aces and let/stroke calls (D14) |
| Team mode and individual stat recording | F | |
| Voice stat recording | P | Team sports only, iOS 26 and later |
| Quick score, offline | F | |
| Player rotations and playing time | F | iPad only (iPad Team Mode), not on iPhone. Records time played per player. No check against a target or minimum game time, so never claim game-time compliance (for example AFL Junior Rules) |
| Match Invitations (distributed stat recording) | F | |
| Spreadsheet team import (PlayHQ .xlsx/.csv) | F | Write "PlayHQ" as plain text; no logo, no partnership implied |
| Game pack export/import | F | |
| iPad Team Mode (magnet board, lineup planning) | F | iPad only |
| Share Extension | F | |

### Track
| Feature | Tier | Notes |
|---|---|---|
| Game history and per-game activity timeline | F | Free keeps up to 20 saved games; Premium unlimited |
| Career History and career stats | F | "Career History" is the site name for Game history (all sports and teams) plus Career stats (per sport). Never say "Career Timeline" |
| Post-Game Triage Dashboard | F | |
| Perception vs Reality | F | |
| Player sentiment and reflections | F | |
| One standard Player Card style | F | |
| Full card library, Share Cards carousel, sticker cards, card configurator | P | |
| AI Season Narratives | P | |
| PDF/CSV export, iCloud sync | P | |

### Train
| Feature | Tier | Notes |
|---|---|---|
| Measure: 14 baseline metrics, log results, trend + progress chart | F | |
| Age and sex-specific benchmarking | F | Changed from Premium on 2026-11-19 |
| Goal mode (target per metric, goal line on chart) | F | |
| Custom metrics | F: 1, P: unlimited | |
| BHAG (one big player-level goal) | F | Explain it before using the acronym |
| Development Plan (skills, 2 drills each, outcome goal, S&C goal) | F | |
| Run drills: Beep Test, 800m TT, 2km TT | F | |
| Full run drill library (sprint, interval) | P | |
| Custom run drills | P | |
| Drill Library + Drill Animator | F | AFL drills, plus running drills for every sport (D15) |
| Play Library + Play Animator | F | |
| Training Sessions + Run Session (beep pacing) | F | |
| Drill assignment to a squad, team results | F | |
| Favourite drills | F | |
| Injury prevention and general programs | F | |
| AI training recommendations and AI athleticism insight | P | Regenerates every 30 days or after 5 games |

### Athlete workouts and Training Program (added 2026-12-10)

Owner decisions, 2026-12-10:

| ID | Question | Answer |
|---|---|---|
| D25 | Is the athlete workouts feature released? | **Live in the App Store build.** |
| D26 | Tier split | **Final, as the table below.** It adds Premium items to Train, so "only AI recommendations and the full run drill library are Premium" (D2) is no longer true. Write "all Train tools except AI recommendations, the full run drill library, ScorX templates and AI plans, and PB detail and cards". |
| D27 | Public wording for the age rule (legal review of the wording is pending) | **State the fact only:** "ScorX-written programs are for adults (18+). Under-18s build their own program, with a parent or coach." No safety, medical or "suitable for kids" claims. Don't describe the acknowledgement checkbox or the supervision line. |
| D28 | Names | The Plan-tab card is **Training Program**. The builder has three steps: **Basics, Your week, Review**. The old names "S&C plan", "Plan card" and "Build a program" (as the card's title) are retired. |
| D30 | Which builder design shipped | **Option B of the design mockup** (owner, 2026-12-10): the Training Program screen with every way to get a program, a three-step builder, and a day editor made of exercise cards. Each card has a set table with **+ Add set** (reps typed per set, so 5 · 3 · 1 is just different numbers), and one **⋯** menu with Superset with…, Replace, Reorder and Remove. Supersets show as a coloured rail around the linked cards. Reorder collapses the cards to a list you drag. Phases (blocks) are off by default; when turned on, a later phase starts as "same as before, plus a ramp". |
| D29 | New page | A dedicated Training Programs page is wanted, after `seo-strategy` keyword research (as D17 and D21). |

Name guide: **Training Program** is an athlete's own multi-week program. **Training Sessions** (with Run Session) are the team feature on the Team tab. **Development Plan** is the goal and skills card. Don't use one for another.

**App 2.16 changes (2027-01-01, read from the app code; not checked on a device).** These replace the builder, entry point, coach's program, phase length and run or schedule lines below once 2.16 is live:
- A new program starts on Train with **Set my goal**: Big dream, Nail first (one main measure; 6, 8 or 12 weeks or a date), Where you're at, Your week (drafted around team training and games), My program. The Basics, Your week, Review builder and the "Who wrote it" field are gone.
- A gym day has sections (Warm-up, Power, Main lift, Secondary, Accessory, Injury prevention) with starting sets, reps and rest by age and New to lifting / Experienced (13+). Still no weight is ever set.
- Skills days take drills. Phases can ramp sets, reps or seconds. Up to 16 weeks. Own rest per exercise, equipment filter, hold timer in the logger.
- Start a session → Gym offers a Guided or Empty workout. A coach's program is typed in, or started from a shared program file.
- `training-program-app.html` follows this. Other pages still describe the three-step builder.

**How it works (for copy)**
- **Where:** Train → Plan → **Training Program** card, for every tier and age. It opens one screen with each way to get a program: build your own, add your coach's, and, for 18+ profiles, a ScorX program (template) or an AI plan.
- **Builder, three steps:** **Basics** (name, number of weeks and training days, who wrote it: Me or My coach, who it was set by, notes), **Your week** (a card for each training day: pick exercises, add sets, set the reps for each set, group exercises into supersets, reorder, replace or remove), **Review** (check the week-by-week totals, then save). A program can be split into phases that build up and ease off (optional; up to 12 weeks).
- **Exercises:** a library grouped into eight categories (Speed, Strength, Power and jump, Change of direction, Conditioning, Core and stability, Mobility, Injury prevention), each with sub-types such as Squat or Hinge, and short written coaching cues. Custom exercises can be added.
- **The athlete sets every number.** ScorX supplies the structure and the library. It never suggests, pre-fills or calculates a weight, and the builder has no weight field. A coach's "@ 70%" or "RPE 7" goes in a note as text. In the logger, last time's weight is shown and one tap ("Same as last time") copies it.
- **Run and schedule:** run a program from Start → Gym, or schedule it so each session appears on its day on Today. One scheduled program at a time.
- **Coach's program:** copy a program from TeamBuildr, a spreadsheet or the whiteboard into the builder (set Who wrote it to My coach). ScorX doesn't connect to TeamBuildr or any coach platform. The athlete enters it.
- **Share a program:** as a `.scorxprogram` file by AirDrop, Messages or Mail. It carries the plan only, never weights, results or personal details. It isn't in-app sharing.
- **Logger:** one scrolling list, supersets and circuits shown as a labelled block, exercises in a fixed order, sets pre-filled with the program's reps and confirmed with a tick, optional rest timer, "last time" on each exercise, autosave after every set, resume an unfinished workout, session effort 1–10.
- **Start and Log:** Start a Gym or Field session on your own. Log training already done (a team session or a personal one) in under 30 seconds.
- **Field sessions:** athletes build and run their own skills and running sessions from the existing libraries.
- **Personal bests (PBs):** found automatically from sets the athlete actually did (heaviest weight for 1, 3, 5, 8 or 10 reps; most bodyweight reps; longest hold; fastest timed and best jump or distance results from Measure). No estimated 1RM. A PB card shows the improvement only ("+7.5 kg"), never the absolute load, time or reps.
- **When the trial ends or Premium stops** (PRD 2.10): saved PB cards and PB detail already seen stay visible; new PBs show the PB tag only; an active ScorX program or AI plan pauses at its current week and resumes on upgrade; a program the athlete or their coach wrote is free, so it keeps running.
- **Where the data lives:** on the device only. No account and no sign-in. No cloud sync of workouts, so don't connect them to the iCloud sync or export claims. Works offline.

| Feature | Tier | Notes |
|---|---|---|
| Workout logger, Start, Log, team context, Field sessions (build and run) | F | |
| Training Program builder: build your own, add your coach's, run, schedule, share as a file | F | All ages. Weighted exercises 13+ only; bodyweight work for all |
| PB tag (exercise and date) | F | |
| PB improvement, finish-screen celebration, PB history, PB card | P | |
| PB entry on a logged session | P | |
| ScorX programs (templates) | P | 18+ only. Hidden, not locked, for under-18s |
| AI plans | P | 18+ only. Share the monthly AI insight allowance |
| Saving a field session to reuse | P | |

**Don't claim**
- Any weight, load or percentage suggestion by ScorX, or that programs adapt to the athlete.
- A TeamBuildr (or other platform) integration or import.
- Medical, injury-prevention or "safe for kids" claims.
- Leaderboards or comparing loads (there are none).
- Workouts syncing across devices or exporting to PDF/CSV.
- The Apple Watch link and Apple Health write-back, which stay embargoed until that build is live (see Apple Health, below).
- Any starter "skeleton" or ready-made program for under-18s. It was proposed in the design and is undecided with legal.
- Competitor ratings or complaints from the PRD (D13).

### Premium extras
Unlimited teams, players, games and custom metrics; Family Sharing (5 members); 30-day full trial, no card.

---

## Claims that are now false (remove or reword)
- "Unlimited teams, players and games" for Free, and "no caps / no limits / no retention limit / no roster caps".
- "10 athleticism metrics".
- "Benchmarking is Premium".
- "Training/Train section is Premium" (only AI recommendations and the full run drill library are).
- "No tracking".

### Third round of owner decisions (2026-11-19)

| ID | Question | Answer |
|---|---|---|
| D18 | Meta Pixel on the website | **Keep it, but only behind a cookie consent banner.** Nothing loads until the visitor clicks Accept (Meta Pixel and `js/card/analytics.js`). Declining or ignoring the banner means no tracking. The choice is remembered, and a "Cookie settings" link in the footer lets visitors change it. |
| D19 | Trust line | **"No ads. We never sell your data. Data collection is opt-in and only used to improve the app."** The wording may be shortened to fit, but keep all three points. |
| D20 | App analytics (PostHog) | **Opt-in in the current App Store build.** Off until the user opts in. Used for app improvement only. |
| D21 | `train.html` keyword | **Multi-sport first, AFL second**, e.g. title "Junior Training App: AFL Drills, Beep Test and Fitness Tests". Point AFL-only drill searches at the future `/afl-drills.html`. Research: `documentation/seo-train-keywords.md` on branch `seo-train-keywords`. |
| D22 | `terms.html` legal claims ("no third-party analytics", "no data sharing", E2E encryption) | **Add these to the legal draft branch** `privacy-draft-posthog` for owner/lawyer approval. Don't change them in the release. |

### Fourth round of owner decisions (2026-11-19)

| ID | Question | Answer |
|---|---|---|
| D24 | PostHog analytics retention | **30 days, then deleted.** Stated in `privacy.html`. |
| D23 | Meta Pixel and cookie banner | **Both disabled until ads go live.** Every `consent.js` script tag and footer "Cookie settings" link is commented out with the marker `ADS-OFF`. `js/consent.js`, `css/consent.css` and the gate in `js/card/analytics.js` stay in the repo. To re-enable: `grep -rn "ADS-OFF" --include=*.html .`, uncomment, and get legal review first (retargeting plus a youth audience). While it's off, the website loads no third-party trackers and sets no cookies. |

### Apple Health (2026-11-28, from the HealthKit release checklist)

| Topic | Rule |
|---|---|
| Release | Ships in the next App Store build, with the Home feed. **Don't mention Apple Health in marketing copy** (features, support FAQ, `llms.txt`, blog) until that build is live. Only `privacy.html` and `terms.html` mention it, because the policy must be live before submission. |
| Who | Premium (trial counts), athlete aged 15+, one profile per iPhone, optional. |
| Data | Reads workouts, heart rate during workouts and sleep. Writes games and logged training as workouts (not team sessions). Stored on the device only, not in CloudKit sync, but **included in device backups**. Kept 53 weeks, deleted on disconnect, profile switch or deletion, or age change. |
| AI | Weekly summary (up to 8 weeks: sessions, rest days, average sleep) goes to Anthropic (USA) only after a separate consent. Saved AI recommendations stay after disconnect. |
| Never say | "Never sent to iCloud" (it is in iPhone backups). "AI summaries are not stored" (Anthropic may keep them for a limited time). Any medical, injury-prevention or readiness claim. |
| Open for the owner | Anthropic retention period (policy says "a limited time"; state the period or get zero data retention). Minimum age in EU markets (digital consent age 13 to 16). Privacy label, PIA, App Review notes and the web help pages are not in this repo. |
