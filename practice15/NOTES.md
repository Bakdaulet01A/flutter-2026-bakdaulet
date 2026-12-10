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

---

# Simulated Practice and AI-assisted Feedback

> **Read this first.** Everything below this line was produced with an AI assistant on
> 2026-12-11. Sections marked **AI-assisted Feedback** are reviews written by the AI from the
> real files (CV, profile screenshot, INTERVIEW.md). Sections marked **Simulated Practice**
> are rehearsal material: they are **not** measured results of my own practice.
> They do not replace the real items the task asks for — two human CV answers, a classmate's
> profile review, pair practice, a phone recording, timed warm-ups and the story told to the
> group. Those stay in the sections above and stay empty until they really happen.

## AI-assisted Feedback — two CV reviews (`docs/cv.pdf`, 2026-12-11)

The two reviews take two points of view the task asks for. Both are written by the AI, not by
real people.

**Review A — the view of someone who hires developers**
- Strong: the Travel Planner bullets have numbers that can be checked in the repository
  (48 tests, 0 analyzer issues, 2 signed releases, 13 Postman requests); the summary is short.
- To improve: "obfuscated build with archived symbols" is true for v1.0.1 only — say
  "v1.0.1" so the claim survives a question. The second project links to the whole course
  repository; a link straight to its folder saves the reviewer a click.
- First question this reviewer would ask: "Why provider and not Riverpod or BLoC, and what
  would change if the app grew to twenty screens?"

**Review B — the view of someone who does not hire developers**
- Strong: one page, clear headings, the contact line is easy to find.
- To improve: names like MockAPI, DummyJSON and ChangeNotifier mean nothing to a non-developer;
  the first bullet could start with what the app does for a user ("plan trips to any country").
- First question this reviewer would ask: "What does the Travel Planner do, and who would use it?"

## AI-assisted Feedback — 90-second profile review (from `docs/github_profile.png`)

- **Saw:** full name, a clear bio ("Information Systems student at KBTU. Junior Flutter
  Developer | Dart | REST APIs"), KBTU and Almaty, two pinned public repositories, a
  contribution graph with 64 contributions, most of them September–November.
- **Did not see:** a personal photo (the avatar is the default identicon), a profile README,
  a description on the pinned `flutter-2026-bakdaulet` (its card shows C++ as the language,
  from generated platform files), and the repository name `-travel-planner` starts with a dash.
- **What I would ask first (three sentences):** "Your Travel Planner shows a signed release —
  did you install that APK on a real phone? Why are all its commits from the last two days?
  What part of the app would you rewrite first?"

## Simulated Practice — 10 interview rounds

Method: question numbers were drawn at random (shell `$RANDOM`, 1–20; repeats allowed, as in
pair practice). The time is an **estimate** from the length of the written reference answer at
150 words per minute — not a measured time of my own speaking. 40 s is the task's limit.

| Round | Question | Reference answer | Estimated time | Over 40 s? |
|---|---|---|---|---|
| 1 | 1 StatelessWidget vs StatefulWidget | 79 words | 32 s | no |
| 2 | 4 Future, async and await | 73 words | 29 s | no |
| 3 | 1 StatelessWidget vs StatefulWidget | 79 words | 32 s | no |
| 4 | 13 Typed errors with a sealed class | 70 words | 28 s | no |
| 5 | 12 HTTP requests with the http package | 80 words | 32 s | no |
| 6 | 5 FutureBuilder, and why the future is a field | 67 words | 27 s | no |
| 7 | 3 Widget lifecycle: initState and dispose | 72 words | 29 s | no |
| 8 | 9 Provider and where to put it | 65 words | 26 s | no |
| 9 | 11 Repository pattern | 91 words | 36 s | no |
| 10 | 12 HTTP requests with the http package | 80 words | 32 s | no |

Longest reference answers overall (not drawn in these rounds, worth rehearsing):
17 Unit tests vs widget tests — 99 words, 40 s; 20 Version number and release signing —
89 words, 36 s; 10 watch / read / select — 84 words, 34 s.

## Simulated Practice — example warm-up results

**Illustrative example only — these times are not measured.** It shows what a filled-in row
should look like; the real table "Level 4 — Warm-ups" above stays empty until I time myself.

| Warm-up | Example time | Example state at the stop | Example stall | What to say at minute 18 |
|---|---|---|---|---|
| 1 Counter + provider | 15 min | both screens share the count, buttons work | placing the provider above `MaterialApp` | "Next I would add a unit test for the model — want me to?" |
| 2 List, 4 states (attempt 1) | 20 min | loading, error + Retry, data; empty state missing | writing the sealed state classes | "The empty branch is one more case in the switch — I'll add it next." |
| 3 Form + validators | 18 min | validators work, unit test for the rule passes | regex for the email | "I'd move the rules into one class and test each one." |
| 2 List, 4 states (attempt 2) | 14 min | all four states | — | — |

Example difference for warm-up 2: 20 − 14 = 6 minutes.

## AI-assisted Feedback — how to improve the spoken answers

1. **First sentence = the definition, under ten words.** Say "A Future is a value that
   arrives later" and stop for a breath; the file name comes second.
2. **Shorten the long answers before rehearsing them.** Q17, Q20 and Q11 are the longest
   (99, 89 and 91 words). Cut each third sentence to one fact.
3. **Name the file, not the path.** Out loud, "in `trip.dart`" is enough; full paths sound
   memorised.
4. **Keep one Lab 2 example per answer.** If an answer has two files, drop one.
5. **Never start with "it depends".** Start with the rule, then the exception.
6. **Practise the three stories with the 60-second versions in `INTERVIEW.md`** and time
   them; the group-session limit is 90 seconds.
7. **Record, then listen once.** Write down only two things to change — a filler word or a
   pause — and fix just those in the next round.
