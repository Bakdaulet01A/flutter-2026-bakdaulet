# Practice 15 — Notes

Only real observations go here. Empty fields stay empty until the thing has happened.

## Status without Lab 2

| Level | Can be done now | Blocked by Lab 2 |
|---|---|---|
| 1 GitHub | profile (name, photo, bio), 90-second self review | repo rename, README, screenshots, topics, Release v1.0.1 |
| 2 CV | skills keep/learning, layout | project paragraph link to the Lab 2 repo |
| 3 Twenty questions | answers written (reconstructed list, Lecture 15 missing); pair practice and recording still to do | — |
| 4 Warm-ups | all three, both timings of warm-up 2 | — |
| 5 Stories | bug story, design decision | "what I would do differently in Lab 2" |

## Level 1 — Ninety seconds on GitHub

### Contribution graph
- What the last two months look like: _
- What a reviewer concludes from it: _

### My profile, private window, 90 s timer
- Saw: _
- Did not see: _

### Classmate's profile (name/handle: _)
- Saw / did not see: _
- What I would ask them first (three sentences): _

## Level 2 — CV feedback ("what would you ask me first?")
- Person who hires developers: _
- Person who does not: _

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
