# Practice 15 — Notes

Only real observations go here. Empty fields stay empty until the thing has happened.

## Status (2026-12-11, Lab 2 Travel Planner published)

| Level | Done | Still open (mine to do unless noted) |
|---|---|---|
| 1 GitHub | Lab 2 repo audited (below); Releases v1.0.0 / v1.0.1 with arm64 APK; history clean; topics added; README polished (lab2 commit `e1e1c0a`) with the list and the offline state (`docs/screenshots/offline_catalogue.png`, my manual check on the emulator, 2026-12-11); lab2 commits not pushed yet ; profile name, bio and two pinned repositories set | profile photo (screenshot shows the default identicon); repo name (optional); 90-second reviews |
| 2 CV | `docs/cv.pdf` with real personal data, one A4 page, project paragraph with the Travel Planner link, skills + learning | AI-assisted review recorded and applied (summary, measurable results); still: send to two people and record their answers |
| 3 Twenty questions | 20 answers rewritten on Lab 2 files (reconstructed list, Lecture 15 missing) | pair practice (stars), recording |
| 4 Warm-ups | reference solutions checked by hand and by tests | the timed attempts, warm-up 2 twice |
| 5 Stories | three stories from Lab 2 in `INTERVIEW.md` | "wrong first guess" beat; telling one story to the group |

## Level 1 — Ninety seconds on GitHub

### Lab 2 repository audit (2026-12-11, read-only: local git + public GitHub API)

| Item | Found | Status |
|---|---|---|
| Name | `-travel-planner` (leading dash) | Rename to `travel-planner` in GitHub settings — mine to do |
| Description | "Flutter REST API Travel Planner — Mobile Development Lab 2" | OK |
| Topics | `dart`, `flutter`, `provider` (added by me; confirmed through the GitHub API on 2026-12-11) | OK |
| Visibility | public | OK |
| README | what it is, run lines with `USE_FAKES`, architecture in five lines, 48 tests, Releases link | OK |
| README screenshots | catalogue, offline state (banner "Offline: showing the list saved …" + saved catalogue), country detail, profile, About | OK — list + offline state as the task asks |
| README Team / Decisions | placeholders | Open — R45; team data must come from the team |
| Tree | `lib/core`, `lib/features`, `test/` at the top | OK |
| History | `git log --all --diff-filter=A`: no `key.properties`, `.jks`, `.keystore`, `build/`, APK or symbols; only `android/key.properties.example` with placeholders | OK |
| `git log --oneline` | 7 commits, each names a step (fakes → real APIs → Postman → v1.0.0 → v1.0.1 → audit) | Reads like a plan |
| Release | "Travel Planner v1.0.0" and "Travel Planner v1.0.1" (pubspec `1.0.1+2`), `app-arm64-v8a-release.apk` in both, `symbols-1.0.1.zip` in v1.0.1 | OK |

### Contribution graph
- What the commit history shows (from `git log`, not from the profile page): Lab 2 —
  7 commits, all on 2026-12-10 and 2026-12-11; course repository — commits on 10 days
  from 2026-09-17 to 2026-12-10, 25 of 40 on 2026-10-21.
- What a reviewer concludes from it: Lab 2 looks like a two-day final push, and the course
  repository has one big catch-up day. Next repository: commit as each step is done.
- What the profile graph itself looks like (from `docs/github_profile.png`, 2026-12-11):
  "64 contributions in the last year", a few squares in Jan–Feb, most activity Sep–Nov,
  then the Lab 2 commits in December.

### GitHub profile setup (2026-12-11, evidence: `docs/github_profile.png`)

| Item | What the screenshot / public API shows | Status |
|---|---|---|
| Name | Bakdaulet Absatarov | Done |
| Bio | "Information Systems student at KBTU. Junior Flutter Developer \| Dart \| REST APIs" | Done |
| Company / location | KBTU · Almaty, Kazakhstan | Done |
| Pinned repositories | `-travel-planner` (Lab 2) and `flutter-2026-bakdaulet` (course practices) | Done — two pinned |
| Photo | The avatar in the screenshot is the GitHub default identicon (generated pattern), not a personal photo | Open — upload a photo, then retake the screenshot |
| Reviewer note | The pinned `flutter-2026-bakdaulet` card has no description and shows C++ as the main language (generated platform files) | Optional: add a description |

### My profile, private window, 90 s timer
- Saw: _
- Did not see: _

### Classmate's profile (name/handle: _)
- Saw / did not see: _
- What I would ask them first (three sentences): _

## Level 2 — CV feedback ("what would you ask me first?")
- Person who hires developers: _
- Person who does not: _

### AI-assisted CV review (2026-12-11)
Source: AI-assisted CV review. It is not one of the two human answers the task asks for;
those fields above stay open until real people answer.

1. The CV is well-structured, concise, and easy to read. Recommendation: add a short
   professional summary.
2. Technical skills and project achievements are presented clearly. Recommendation:
   highlight measurable results.

Applied in `docs/cv.pdf` (still one A4 page): a three-line Summary; the Travel Planner
entry turned into bullets with numbers that come from the Lab 2 repository — 7 screens,
3 APIs, 48 tests, 0 analyzer issues, 2 signed releases, token sent to 1 of 3 APIs,
13 Postman requests.

## Level 3 — Pair practice and recording
- Pair practice: date _, partner _, rounds _ ; starred questions: _
- Recording (5 questions): which ones _
- Two things I would change: 1. _ 2. _

## Level 4 — Warm-ups (timed, 20 minutes, out loud)

Reference solutions written with assistance live in `warmups/`
(all three pass `flutter analyze` and `flutter test`). They are **not** the timed attempts.
Timed attempts are mine, done from an empty `flutter create`, committed when the timer stops.

| Warm-up | Date | Got to (honest state at 20:00) | Stalled at | What I'd say at minute 18 |
|---|---|---|---|---|
| 1 Counter + provider | _ | _ | _ | _ |
| 2 List, 4 states (attempt 1) | _ | _ | _ | _ |
| 3 Form + validators | _ | _ | _ | _ |
| 2 List, 4 states (attempt 2, +2 days) | _ | _ | _ | _ |

- Warm-up 2: attempt 1 took _ min, attempt 2 took _ min → difference _ min.

### Reference solutions — manual run (2026-12-10, emulator Pixel 7 (2))

This is a check of the reference code in `warmups/`, not a timed attempt.

| Warm-up | What I checked by hand | Result |
|---|---|---|
| 1 Counter | Count changes from the button on each screen; both screens show the same value | Works |
| 2 List | Data list shown; network error shown with Retry; Retry works | Works |
| 2 List | Empty state | Works — checked by hand in a second run on the same day, after a "Toggle empty list" button (inbox/list icon in the app bar) was added; also covered by the tests `data, empty and error states` and `empty toggle shows the empty state and back` |
| 3 Form | Validators reject invalid input and accept valid input | Works |

Automated: `flutter analyze` — no issues, `flutter test` — all passed, in all three projects.

## Level 5 — Story told to the group
- Which story: _ ; time: _ s (target < 90 s)
