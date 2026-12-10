# Practice 15 — Interview Day

| Path | What |
|---|---|
| `NOTES.md` | Status table, 90-second notes, CV feedback, warm-up timings (filled as they happen) |
| `INTERVIEW.md` | Twenty answers (reconstructed question list) and the three stories |
| `docs/cv.pdf`, `docs/cv.html` | One-page CV and its source; `[bracketed]` fields are personal data to fill in |
| `docs/cv_draft.md` | First CV draft (superseded) |
| `lab2_prep/` | README template and release checklist for the future Lab 2 repository |
| `warmups/warmup1_counter` | Counter + ChangeNotifier shared by two screens |
| `warmups/warmup2_list` | Fake repository that fails on demand; loading / error+Retry / empty / data |
| `warmups/warmup3_form` | Form + GlobalKey, controllers disposed, validators unit-tested |

Regenerate the CV PDF after editing `docs/cv.html` (PowerShell):

```
& "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe" --headless --no-pdf-header-footer --print-to-pdf="$PWD\docs\cv.pdf" "$PWD\docs\cv.html"
```

Run a warm-up:

```
cd warmups/warmup2_list
flutter pub get
flutter test
flutter run -d chrome
```
