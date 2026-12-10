# SEO keyword research: Training Program page

Researched 2026-12-10 (decision D29 in `app-facts.md`). Method: seo-strategy skill plus 8 web searches on candidate queries.

**Caveat first:** search volumes were NOT measured. The search tool is US-based, so it shows mostly App Store listings and not true Australian rankings. Everything below is relative judgement (how many apps target a phrase, how natural the phrasing is). Australian volumes for all of these are small. Check Google Search Console and Google autocomplete in an AU browser before the page goes live, and re-rank if the data disagrees.

## 1. Keywords

**Primary: `training program app`** (page framed as "for athletes", used with "gym program" in the title)
- Matches the in-app name (D28 "Training Program"), so the page and the app say the same thing.
- Clearly separate from train.html ("junior training app", AFL drills, beep test, fitness tests).
- "workout program builder app" is crowded with generic builders (Workout Maker, WorkoutBuilder, Gym Life, IDEAfit). "Training program app" is less contested, but it is broad. The athlete modifier ("for athletes", "AFL", "netball") is what makes it winnable.

**Secondary (use in H2s, body and FAQ)**
| Keyword | Why |
|---|---|
| `gym program app for teenagers` / `gym program for teenage athletes` | Parent and teen phrasing. Weak competition: the top app result is a 2019 school app (Resistance Training for Teens) plus local-council programs. Best fit with the audience. Use "teen athletes", not a safety angle. |
| `strength and conditioning program app` (also "S&C program app") | Academy and school phrasing. Competition is TeamBuildr, TrainHeroic, Peak Strength, OnlyStrength, mostly US coach-led. ScorX angle: free, athlete-owned, no coach account. |
| `workout program builder app` / `create your own workout plan app` | High-intent builder query. Crowded, so a secondary only. Angle: sets table, supersets, phases, free. |
| `log coach's gym program app` / `enter coach's program` | Genuine gap. Search results show coach-assigns-athlete-logs apps, but nothing for "my coach gave me a spreadsheet". Do not mention TeamBuildr integration (not a feature). |
| `personal best tracker gym app` / `PR tracker app` | Crowded by lifting logs (Lyfta, Gains, GainLog), so use as an H2 and FAQ term. ScorX angle: PBs found automatically from sets actually done. |
| `AFL gym program` / `netball gym program` (sport modifiers, H2 and FAQ only) | Results are paid PDFs, Payhip templates and TrainHeroic coach programs. Intent is "give me a program", which ScorX does not do for under-18s. Mention only as "build your own AFL pre-season program". Do not target the "free program" intent. |

**Do not target:** "free personal trainer app", "AFL workout plan free", "best gym program for 14 year olds", "safe weights for kids", "AI workout plan". These imply ScorX prescribes programs to minors (D27) or invite safety claims. Also avoid "alternative to TrainHeroic/TeamBuildr" pages: there is no sourced comparison basis.

## 2. Page metadata

- **Slug:** `/training-program-app.html`
- **Title (56 chars):** `Training Program App: Build and Log Gym Programs | ScorX`
- **Meta description (151 chars):** `Build a multi-week gym, strength and speed program on iPhone, or enter your coach's. Log every set and see personal bests found for you. Free to start.`
- **H1:** `Training program app for athletes: build it, log it, beat it` (alternative: `Build your own training program on your iPhone`)

Keep "Free to start" accurate: building, running and scheduling are Free. PB improvement and cards, ScorX templates and AI plans are Premium (D26).

## 3. H2 outline and FAQ

| # | H2 | Keywords served |
|---|---|---|
| 1 | Build a multi-week program in three steps (Basics, Your week, Review) | workout program builder app, create training program app |
| 2 | Sets, supersets and phases, the way your gym session actually runs | gym program app, workout program builder |
| 3 | Got a program from your coach? Enter it in minutes | log coach's gym program app, S&C program app |
| 4 | A gym program app for teen athletes and their parents | gym program app for teenagers (state: under-18s build their own program, with a parent or coach, per D27) |
| 5 | Strength, speed and conditioning exercises for AFL, netball, rugby, basketball and soccer | strength and conditioning program app, AFL gym program, netball gym program |
| 6 | Log every session, with last time's numbers on screen | workout logger, log gym workouts app |
| 7 | Personal bests found for you | personal best tracker gym app |
| 8 | You set every weight | trust and differentiation: ScorX never suggests a weight (do not say "safe") |
| 9 | What's free and what's Premium | pricing intent, ScorX programs and AI plans for adults 18+ |

**FAQ (5 to 7, FAQPage schema):**
1. What is the best app to build my own gym program? (answer honestly: ScorX, free, on iPhone; no ranking claims)
2. Can I put my coach's program into ScorX? (yes, by hand; no TeamBuildr import)
3. Is there a gym program app for teenage athletes? (under-18s build their own with a parent or coach; ScorX-written programs are 18+)
4. How do I track personal bests in the gym? (automatic from sets done; no estimated 1RM)
5. Does ScorX tell me what weight to lift? (no, you set every number)
6. Can I use ScorX for an AFL or netball pre-season program? (yes, build your own; no ready-made plan for under-18s)
7. Is the training program builder free? (Free; Premium extras listed in section 9)

Do not add an FAQ on "is it safe for kids" or "what weight should a 15 year old lift".

## 4. Differentiation from train.html and internal links

- **train.html** targets "junior training app": multi-sport, AFL drills, beep test, fitness tests, drill library (D21). Intent: discover drills and test results.
- **This page** targets athlete-owned gym and S&C program building and logging. Intent: build or enter a multi-week program, then log it. No drill library, beep test or fitness-test copy here beyond a single link.
- Keep "junior training app", "AFL drills", "beep test" out of this page's title, H1 and H2s. Keep "gym program", "S&C" and "program builder" off train.html.

**Links to add (do not edit any files now; for the build step):**
- From train.html: one contextual link in a "Build a session" or "Goals" section to `/training-program-app.html`, anchor "build your own training program".
- From this page back to `/train.html` (anchor "junior training app" or "drills and fitness tests"), `/features.html`, `/pricing.html`, and `/sports.html` (or sport pages) for the sport list.
- From `features.html`, `how-it-works.html`, and the site nav or Train dropdown (if one exists): link to the new page.
- Add to `llms.txt` and `sitemap` as per CLAUDE.md. Future `/afl-drills.html` should link here only for gym work.

## 5. What ranks now (US-based search tool, so indicative only)

| Query | Who ranks | Takeaway |
|---|---|---|
| workout program builder app | App Store listings (Workout Maker, WorkoutBuilder, Gym Life, Workout Program Generator), IDEAfit | Crowded with app-store pages. Many generate plans, which ScorX does not. |
| gym program app for teenagers australia | Newcastle Uni "Resistance Training for Teens" app (2019), Fitness First, Centr, council teen gym programs | Weak, outdated. Best opening. |
| strength and conditioning app for athletes | StrengthFarm, OnlyStrength, Peak Strength, TeamBuildr, Strength Academy | Coach-led or paid, US-centric. |
| AFL strength program app | TrainHeroic marketplace, Boostcamp, Vector Football (AI), PDF programs | Prescribed programs. Not our intent. |
| training program app junior athletes | Kid Strength (8 to 14), GymPact, YAPtraining, TrainHeroic | Prescribed or periodised programs for kids. ScorX deliberately differs (athlete builds their own). |
| netball/AFL academy gym program | Payhip PDFs, school and academy pages, RookieMe | Paid templates. Not our intent. |
| create workout plan / PB tracker app | Lyfta, Gains, GainLog, GymNotes, Hevy-style logs | Very crowded. Use as supporting sections only. |
| log coach's program app | BridgeAthletic, Strength Coach Pro, Lograr, YourProgram | Coach-assigned. No "enter your coach's program yourself" page. A gap. |

Reality check: App Store listings dominate "app" queries and ScorX is a young domain, so expect long-tail wins (teen and coach's-program phrasing) first and head terms later. Pair the page with App Store keyword and description alignment and one or two blog posts (for example "How to enter your coach's gym program").
